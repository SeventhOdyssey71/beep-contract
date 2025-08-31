module beep_contract::beep {
    use sui::event;

    /// The Beeper object that can beep
    public struct Beeper has key, store {
        id: UID,
        beep_count: u64,
    }

    /// Event emitted when a beep occurs
    public struct BeepEvent has copy, drop {
        beeper_id: address,
        beep_count: u64,
        message: vector<u8>,
    }

    /// Create a new Beeper object and transfer it to the sender
    public entry fun create_beeper(ctx: &mut TxContext) {
        let beeper = Beeper {
            id: object::new(ctx),
            beep_count: 0,
        };
        transfer::transfer(beeper, tx_context::sender(ctx));
    }

    /// Make the Beeper beep!
    public entry fun beep(beeper: &mut Beeper) {
        beeper.beep_count = beeper.beep_count + 1;
        
        event::emit(BeepEvent {
            beeper_id: object::uid_to_address(&beeper.id),
            beep_count: beeper.beep_count,
            message: b"BEEP!",
        });
    }

    /// Get the number of times this Beeper has beeped
    public fun get_beep_count(beeper: &Beeper): u64 {
        beeper.beep_count
    }

    #[test_only]
    use sui::test_scenario;

    #[test]
    fun test_beep() {
        let mut scenario = test_scenario::begin(@0x1);
        
        // Create a beeper
        test_scenario::next_tx(&mut scenario, @0x1);
        {
            create_beeper(test_scenario::ctx(&mut scenario));
        };
        
        // Beep and check count
        test_scenario::next_tx(&mut scenario, @0x1);
        {
            let mut beeper = test_scenario::take_from_sender<Beeper>(&scenario);
            assert!(get_beep_count(&beeper) == 0, 0);
            
            beep(&mut beeper);
            assert!(get_beep_count(&beeper) == 1, 1);
            
            beep(&mut beeper);
            assert!(get_beep_count(&beeper) == 2, 2);
            
            test_scenario::return_to_sender(&scenario, beeper);
        };
        
        test_scenario::end(scenario);
    }
}