%% Randomly named supervision tree file
-module(bca75cd3b30e17fb_sup).
-behaviour(supervisor).

%% API
-export([start_link/0]).

%% Supervisor callbacks
-export([init/1]).

%% Helper macro for declaring children of supervisor
-define(CHILD(I, Type), {I, {I, start_link, []}, permanent, 5000, Type, [I]}).

%% ===================================================================
%% API functions
%% ===================================================================
start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

%% ===================================================================
%% Supervisor callbacks
%% ===================================================================
init([]) ->
    % Define child specifications here
    ExampleServer = ?CHILD(example_server, worker),
    Children = [ExampleServer],
    RestartStrategy = {one_for_one, 5, 10},
    {ok, {RestartStrategy, Children}}.