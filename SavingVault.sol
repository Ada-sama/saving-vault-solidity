// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

  error ZeroDeposit();
  error GoalAlreadyWithdrawn();
  error TargetNotReached();
  error TraansferFailed();

contract SavingVault {
    struct Goal {
        string name;
        uint256 targetAmount;
        uint256 savedAmount;
        bool withdrawn;
    }
    mapping(address => Goal[]) public userGoals;
      function createGoal(string memory _name, uint256 _targetAmount) public{
         userGoals[msg.sender].push(
            Goal({
                name: _name,
                targetAmount: _targetAmount,
                savedAmount: 0,
                withdrawn: false

            })
         );
      }
      function deposit(uint256 _goalindex) public payable {
        if (msg.value == 0){
            revert ZeroDeposit();
        }
        Goal storage goal = userGoals[msg.sender][_goalindex];
        goal.savedAmount += msg.value;
      }

      function withdraw (uint256 _goalindex) public {
        Goal storage goal = userGoals[msg.sender][_goalindex];
        if ( goal.withdrawn){
            revert GoalAlreadyWithdrawn();
           
        }
         if ( goal.savedAmount < goal.targetAmount) 
         revert TargetNotReached();
         uint256 amount = goal.savedAmount;
          goal.withdrawn = true;
        (bool sent, ) = payable(msg.sender).call{ value: amount}("");
        if (!sent){
            revert TraansferFailed();
        }
         
      }

     
}