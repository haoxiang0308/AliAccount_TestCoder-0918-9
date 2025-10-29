const { expect } = require('chai');
const { addNumbers, isEven } = require('./utils');

describe('Utils Functions', function() {
    describe('addNumbers', function() {
        it('should add two positive numbers correctly', function() {
            const result = addNumbers(2, 3);
            expect(result).to.equal(5);
        });

        it('should add two negative numbers correctly', function() {
            const result = addNumbers(-2, -3);
            expect(result).to.equal(-5);
        });

        it('should add a positive and negative number correctly', function() {
            const result = addNumbers(5, -3);
            expect(result).to.equal(2);
        });

        it('should handle zero correctly', function() {
            const result = addNumbers(0, 0);
            expect(result).to.equal(0);
        });
    });

    describe('isEven', function() {
        it('should return true for even numbers', function() {
            expect(isEven(2)).to.be.true;
            expect(isEven(0)).to.be.true;
            expect(isEven(-4)).to.be.true;
        });

        it('should return false for odd numbers', function() {
            expect(isEven(1)).to.be.false;
            expect(isEven(3)).to.be.false;
            expect(isEven(-5)).to.be.false;
        });
    });
});