import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../blocs/counter_bloc/counter_bloc.dart';

class BlocCounterScreen extends StatelessWidget {
  const BlocCounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CounterBloc(),
      child: const BlocCounterView(),
    );
  }
}

class BlocCounterView extends StatelessWidget {
  const BlocCounterView({super.key});

  // void increasCounterBy(BuildContext context, [int value = 1]) {
  //   context.read<CounterBloc>().add(CounterIncreased(value));
  // }

  // void resetCounter(BuildContext context) {
  //   context.read<CounterBloc>().add(CounterReset());
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: context.select((CounterBloc counterBloc) {
          return Text('BLoC Counter ${counterBloc.state.transactionCount}');
        }),
        actions: [
          IconButton(
            // onPressed: () => resetCounter(context),
            onPressed: () => context.read<CounterBloc>().resetCounter(),
            icon: const Icon(Icons.refresh_outlined),
          ),
        ],
      ),
      body: Center(
        child: context.select((CounterBloc counterBloc) {
          print('renderizandose');
          return Text('Counter value: ${counterBloc.state.counter}');
        }),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: .end,
        children: [
          FloatingActionButton(
            heroTag: '1',
            onPressed: () => context.read<CounterBloc>().increaseBy(),
            child: const Text('+1', style: TextStyle(fontSize: 18)),
          ),
          const SizedBox(height: 15),
          FloatingActionButton(
            heroTag: '2',
            onPressed: () => context.read<CounterBloc>().increaseBy(2),
            child: const Text('+2', style: TextStyle(fontSize: 18)),
          ),
          const SizedBox(height: 15),
          FloatingActionButton(
            heroTag: '3',
            onPressed: () => context.read<CounterBloc>().increaseBy(3),
            child: const Text('+3', style: TextStyle(fontSize: 18)),
          ),
        ],
      ),
    );
  }
}
