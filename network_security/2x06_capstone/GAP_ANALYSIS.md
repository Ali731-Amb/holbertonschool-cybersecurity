| Requirement | Current state | Target | Gap | Risk | Source | Priority |
|---|---|---|---|---|---|---|
| [1] Segmentation | FLAT NETWORK. Everything is on the same subnet (192.168.1.x). | Must support WAN, LAN (Internal), and DMZ (Public). | Database + Finance + Guest + Office on the same switch; no WAN, LAN or DMZ exists. | Entry point: compromised device on the guest WiFi. Path: everything is on the same switch, so it is reachable through lateral movement. Consequence: encryption of the DB, business shutdown. | Docs D & C | P3 × I3 = 9 |
| [2] Remote access | SSH open to the entire Internet (Root enabled) | Encrypted, authorized personnel only. | Anyone on the Internet can access it; SSH has the root account, so everything is accessible and the attacker can modify everything. | Entry point: SSH open to everyone, therefore reachable. Path: the attacker guesses the root password by brute force. Consequence: SSH reachable by everyone and in root mode, so the main machine with all privileges; the attacker can do and modify everything and see all cleartext traffic. | Docs C & B | P3 × I3 = 9 |
| [3] FTP | FTP server running in cleartext. | FTP required for Finance | FTP encrypts nothing; all information travels in cleartext, so credentials and information are exposed. | Entry point: credential theft on the FTP flow intercepted on the Internet by the attacker, access to the user account. Path: moving up through the network to gain access to everything. Consequence: can modify all invoices (name, amount, bank details). | Docs C & B | P2 × I3 = 6 |
| [4] Default Deny | No Firewall active. | "Default Deny" policy. | No firewall, so no traffic is filtered, so anyone can get into the network. | Entry point: the Internet. Path: through the network's entry point. Consequence: access to everything (Finance, Office, DB); all traffic passes through, enabling attacks 1, 2 & 3. | Docs C & D | P3 × I3 = 9 |
| [5] Redundancy | Single Point of Failure. | Out of scope | A single Linux gateway: all traffic (Internet, remote access, FTP) depends on it; no backup equipment. | Cause: hardware or software failure of the gateway (not maintained for 10 years). Path: no traffic flows anymore. Consequence: total shutdown (no Internet, no remote access, no FTP for Finance). Criterion affected: Availability. | Docs A & C | P2 × I3 = 6 — Out of scope: not addressed, to be recommended to the client |

**Risk = Probability × Impact**

**Probability**
- Low (1): requires privileged access already obtained
- Medium (2): requires access to the internal network or physical presence
- High (3): exposed to the Internet or already exploited

**Impact**
- Low (1): no data affected, minor inconvenience
- Medium (2): non-critical data affected
- High (3): business shutdown or critical data affected
