Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6F0BA606A33F
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 23:58:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hJM26tdF
Received: by kanga.kvack.org (Postfix)
	id 72B1F6B05B1; Sat, 28 Nov 2026 18:58:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 702B76B05B2; Sat, 28 Nov 2026 18:58:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 618DC6B05B3; Sat, 28 Nov 2026 18:58:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 0F3726B05B1
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:58:23 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 896541C40DF
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 23:58:22 +0000 (UTC)
X-FDA: 85486194444.01.FDC7DC8
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf19.hostedemail.com (Postfix) with ESMTP id EB9AD1A000D
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 23:58:20 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hJM26tdF;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795910301;
	b=uVyulWr25U34hUiJ0EWRXtuw8+Om2zulKgJ2Zcqrf7YTJKlw31TWUJrQxUeQGb3zaN2cZZ
	qWvg/hNLtdOfl8ksgoxr2DLv13gfpYStQUWDxjiTRw4bgdrc+ROfSAxqr/byFqonhMLDDm
	W79b0bQ0XL16Oj3O9rMwZ577dSDer1M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795910301;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=73UmZlDMn7DlPLhm2vUoO+2mt5Ag2MKKXYj/P3QMvxI=;
	b=wEKXBQK1tRdb5tr1E+FXi3BvDLWFbeYiRXW5KcZtSSM7Z0h8LyK3yjyGcIlVg3tvD0ThOt
	6kAGQMn0eZinUwpwBA+SPtEcYHIDBsOXtE78dMbbnniNldg7CaQauj7yq4aRhnY65qDAwC
	JaSIsqsvDJ7WUZX9+6Fgr6WdjKysip0=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hJM26tdF;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 145FC609FA;
	Sat, 28 Nov 2026 23:58:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 07D741F00893;
	Sat, 28 Nov 2026 23:58:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795910299;
	bh=73UmZlDMn7DlPLhm2vUoO+2mt5Ag2MKKXYj/P3QMvxI=;
	h=From:To:Cc:Subject:Date;
	b=hJM26tdFhYwsV4TKfBQHdWPM4mRsGER5o8yGjcjNmCTJJ3T6w0yItz6Vi8T3Xb8CR
	 vVKDjJw1hK16zrHzGCy+FhjBYI1McrrXgwIJkjJ0sA4TRlCmOHG6Kovf9tw4U/b1mm
	 gNSVT52fijWziBnPA9M04f8RMaX/QFwFxeXtqghyyt54Fo0SgfaQXI6dMqhM4tqeqv
	 b4T6lZK3J37qTq5BKZe9ZQcKZox9zvjXGErNRS+NrCdmdtjRenVYpQYDH2rTQWjUeR
	 SEdAqPZ/xNws6MrUZlBhVMSO3/zPtQ0hSUScw65k0OHBEqgo7vamCjqVFbY8hXfPeT
	 8oS/cCmlArsog==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: fsdevel@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	bpf@vger.kernel.org,
	containers@lists.linux.dev,
	linux-api@vger.kernel.org,
	linux-arch@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org,
	linux-security-module@vger.kernel.org,
	Aleksa Sarai <aleksa@amutable.com>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Andy Lutomirski <luto@amacapital.net>,
	Arnd Bergmann <arnd@arndb.de>,
	Christian Brauner <brauner@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	Giuseppe Scrivano <giuseppe@scrivano.org>,
	Hugh Dickins <hughd@google.com>,
	James Morris <jmorris@namei.org>,
	Jan Kara <jack@suse.cz>,
	Jeff Layton <jlayton@kernel.org>,
	John Johansen <john.johansen@canonical.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Josef Bacik <josef@toxicpanda.com>,
	Kees Cook <kees@kernel.org>,
	KP Singh <kpsingh@kernel.org>,
	Lennart Poettering <lennart@poettering.net>,
	Matt Bobrowski <matt@bobrowski.net>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Neal Gompa <neal@gompa.dev>,
	Oleg Nesterov <oleg@redhat.com>,
	Paul Moore <paul@paul-moore.com>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Serge Hallyn <sergeh@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Zygmunt Krynicki <zygmunt.krynicki@canonical.com>
Subject: [RFC PATCH v8 00/29] userland: Userland containers
Date: Sun, 29 Nov 2026 01:57:39 +0200
Message-ID: <20261128235808.2369970-1-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: yixcsyc1ip5gqncexpzzuj6rq3qhbjyz
X-Rspamd-Queue-Id: EB9AD1A000D
X-Rspamd-Server: rspam06
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795910300-408647
X-HE-Meta: U2FsdGVkX1/yDx2USzv+9tcZf77WjR2u3xOnPT6Xq49umT3zaN5by8sJYrMDjDDE1hKggrFf5g6mqgBdsdp9dIV9HR9symwrUiTzYQxQC/FgU/6eOf4le2a0uQRWDwQKurwoXPt/oFHBFKUD98w7/MEYcmHnbcOjrfOMmNeo2EBag2EaTLh6MQ9/x2QVlXoqkyUx04m/505RMj+RlsEZKNdB+8sD9Ohi6pQ6e3Tlt/QpmkrtDIcBgfun53G17fcFTcEfMfVVvGmxk/JJLiNOO8pmwjQABjZR1bv6+HH7gecCybnHy3pX3sQGrr/UhdU1vJ1kQrYBB14fnwcGQw9154HW58B7UOeE93QSPUh+tTygZC+iPVcSAAVy/1+n7yhCu+ysiR0UOnwWdRUX4UuvWJ0FM1Gj29aBRBm/qEk0gqm4Xdak5p3WBkskVpdrddzHVf+zzVNpWwd4zdEpeTWnlmS6VEm/Uxx8WxgRPpynzN5RmXw4wmz1vnSzjRsP4SKAh6ZP7/GY0s7CELC2OvEkJrQDeIPrsKJt85RtYGkEzC687QQ/s+lSgoNRM4IAAPyLrVs6cVLKe6Km6/F3WNTjt4d2gICgZ9zS4ragNyapwBkCTxQBjfj+gBDZPksWHMJSEG5Z2ZuvvZfYdZ4OPWABFw0Sor8leIb+hH+psOC7axp7UibbkHT+sv9R1n1leoTf4UzAIzXoCWMj8o7KWBXEzVMjCrJfx/ZhOVo3iInfefwADEJWqh4GcoVU+JXfKPjLZRXNQSNpuG/DnPvSul7DXqJFveSeu/93XjjLhM8q4SsHTH+yaYJhHfYylECS6mezyYW1gC8XlNyABrYjTVNG+2MLoWI1EkzLdOfPH6vhobRt+8/CsoeHMiHKtOkDNoJn9/A6NlRL5GLgGqIpEtx+cxNFhK6u1SFEJ9csipxwHwCpmmrrIKcImhIFxWtvyIf2okzX7lAIYwhrTBUnNVC
 QOhVzw98
 +5zTt4VsJ0npgiNC6Tw8jUQsHKdb5+26nn+/Wdn/W4MDb4UId6AGxv/H/+xm5vSDjfst4FgOi2ts0XJxI2dYyByCc3UIZBlE7xb0CHau1kmxwfCc/EBHoMzrWiA8tKwPio9JVbJQYqQ2LC4mr9m8lpjm6nhzEIFnJYd8noldasbZLyXDXWAvXLoTtliAHowsNJMUTo1QS7wfTGIv+KyUib7rpdoTZb3FH5hrUeyMEVKtX8vsav3R2B4Ll2h/gMjpIXufob5V/gpBBUaFEYn7LOcGOkxFvjTY8mU4gJ7QlLp2QzxlvTiWbAyRQ+CQiFjq9Szx4gAWH3EfaU64kXLqPiXtJXO72wFxi57thTjqa9WCg04OC5irSLYMAteWCoN5N5coVBsLqgKU9uTtTrfR0mNn6WwTIhJ+1zx+LGkbVrQ7IBlxmKD8mrvlBUgyq3BNHVe9cvU2yhxVUYzrhK0ITcVVy2Uh+Y+gzh4E5V3IgU+lECG4LPKk3xUjjCg4mBK0EJQ2SKK87G1ktpWbfrU26iRLu26s7jibbTkrA8Q+O8Ay7Mgl9GH7wuT5S60v+h6G47l8D5t9u6eC9buZhxsaLBkYZGm2SRx9xEDZYSA3QSHx2XdNiJgRhrK4viXTd65L3pDATpOB+mESImAuvRb+pGTta5LfyRjoAuWl//Vo1BblSToH3QfM6Z8r8HqYg8qHJCzYdUZqQp1QGDHfv8TI2b9YkUPjclGjGTJKHEvZB5mj3XBXK/si8dnudsY/fSaSzEZT+T6skz4jsfWGtdbmsw4XvAIO0JEYBDZI58NVoJBj022OH/GmRzUz2VWwXNhNduGWaV6z/WPA6Kf3rB/iCkKOoDij5Zv/fZx9szosQBI1koUqTqcBF/6wPmrRNuil1ywKPvcmghJkeEduQUfj7k82+riEbhig7+ev1sexomgxI+d2aq27Gn6fZFtEyzOg2fNQkRydr5B1AwuZ35mScI9xsLrCX
 9Rerh2DG
 Kd3yK679uhWqQnS7NOpTRB9SKpAmyubYtyy0+JcnGTS9SJAP0Q+YnzvGuSt8ju5TFljU+QKuBo+7HA8cgYTPrlu2jfPt7N1GcX3XagJ15r+1yJbvD77K55fdCg9HqKtKpqrqbmIVgVwHxXHJnlkABHXiPp2EGhaTYhILY8xgscDZsyu/ag/9ceHYezoxbEVP7BmTFi+l99szXa44849xktzM64BYMVjD0hSo/E9r2aAWXMtDKbts3mZqp59phssCYIX5dLqDcCK+08Du0g/SRHr/5P/Z/qBypxQqRQQlOhQ9bGtvJWQ+IpXzBPdH+GGOCBGbAT2hqzXUEjX6ET+2mOmV+IzplaO4v1SRugxBbWQfPinIDTc1Gi1I78fm91wy/5yh4vegAOMCVNMUbsQ3f4S47LJ8ssM39UcyNYRPvXBtvSYTEYhWgXHSC4uLYZBcJhbK8E8+cVPsRlE8RAmrL057S+Qi+UnmdXtlADiN7yGux4GuFSH91e1ti62JeNpqzTebuZ4kYcQjgere0hWE8vqXN1gPc/2eF1gQFBQDmxhd150wYyOnoWDpqXPFwPbTJM1pO+vJL/LFpCZoR5dBqA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

OVERVIEW
========

This is it. This final RFC v8 closes down the circle and wires everything
together. It demonstrates, an alternative, a sequencing based path
forward.

A userland is an anonymous-inode control object with separate build and
live phases that binds together:

1. A full set of detached namespaces owned by a fresh user namespace,
   with optional build-phase opt-in sharing (USERLAND_SHARE_NSFD).
2. A dedicated PID namespace for spawning processes into, signaling
   members, and polling or waiting on PID 1 exit.
3. An initially empty mount namespace (CLONE_EMPTY_MNTNS) populated
   directly in its target user namespace before going live, without
   inheriting host mounts or cloning staged trees, while still allowing
   new mounts to be attached at runtime.

Container runtimes today fork helper processes to write
/proc/<pid>/{setgroups,uid_map,gid_map}, stage mounts via unshare(),
setns(), and pivot_root(), and coordinate half-configured state across
live tasks. Building on David Howells' earlier container object work [1],
the lifecycle follows a two-phase staircase model (similar to Intel SGX
enclave build vs. live state) with no embryonic task state and no
parallel namespace syscall API: ID mappings, shared-namespace allow-lists,
and mounts are configured on file descriptors before any process exists,
mediated by LSM hooks, with runtime mount hotplug preserved.

[1] https://lwn.net/Articles/780364/

SYSCALLS
========

New system calls:

1. userland_open(): open an anonymous-inode container control fd in its
   build phase (USERLAND_INIT), owning a fresh user namespace and
   detached mount, PID, UTS, IPC, network, cgroup, and time namespaces.
2. userns_set_idmap(): atomically configure USERNS_SETGROUPS_ALLOWED and
   UID, GID, and project ID map extents on a CLONE_NEWUSER nsfs fd.

Extensions to existing system calls:

1. move_mount() (MOVE_MOUNT_T_MNTNS, MOVE_MOUNT_CLONE): install "/" and
   relative submounts into a mount namespace fd before entry or at
   runtime, and recursively bind-clone subtrees without OPEN_TREE_CLONE.
2. clone3() (CLONE_INTO_USERLAND, struct clone_args.userland): spawn PID
   1 and subsequent processes directly into a userland without mutating
   the caller's own live state.
3. fsopen() / fsconfig() / fsmount() (FSCONFIG_SET_USERLAND): bind a
   filesystem context to a userland's namespaces and create mounts
   directly in its user namespace.
4. waitid() (P_USERLAND): wait on a userland fd for PID 1 exit and read
   its exit status without consuming it.
5. pidfd_send_signal(): broadcast signals to member thread groups via a
   userland fd.
6. ioctl() (USERLAND_GET_NSFD, USERLAND_SHARE_NSFD): open member nsfs fds
   and opt cgroup, IPC, UTS, network, or time namespaces into existing
   nsfs fds during USERLAND_INIT.

IMPLEMENTATION
==============

Standalone fd-based setup (patches 01-09) decouples user and mount
namespace configuration from live helper tasks. userns_set_idmap()
validates parent ID ranges against current_cred() so an unprivileged
creator can delegate a userns fd via SCM_RIGHTS to a privileged mapping
daemon. move_mount(..., MOVE_MOUNT_T_MNTNS) installs "/" onto the nullfs
root once and attaches submounts before entry or at runtime, while
MOVE_MOUNT_CLONE mediates recursive bind clones as MS_BIND | MS_REC in
LSMs.

Superblocks are configured in the target user namespace via
FSCONFIG_SET_USERLAND for filesystems opting into FS_USERLAND_MOUNT
(tmpfs, ramfs, devpts, proc, mqueue) or FS_USERNS_DELEGATABLE. Once "/"
is installed, clone3(CLONE_INTO_USERLAND) transitions the userland
through USERLAND_FORKING to USERLAND_RUNNING for PID 1 and admits
subsequent processes until teardown begins. CLONE_VM, CLONE_FILES,
CLONE_FS, and CLONE_SIGHAND are rejected, and whenever the caller's
exec_state originates outside the target user namespace,
exec_state->user_ns stays in that outer user namespace with dumpability
reset to suid_dumpable so member processes cannot ptrace the child or
access /proc/<pid>/{exe,mem,fd} before execve() (e.g. via
openat2(RESOLVE_IN_ROOT) and execveat()).

Once PID 1 exits and zap_pid_ns_processes() reaps all members, poll()
reports EPOLLHUP and waitid(P_USERLAND) returns init's exit status.
Dedicated LSM hooks (wired into Landlock and BPF LSM) mediate userland
allocation, teardown, namespace sharing, process entry, and signaling.

HOTPLUG
=======

1. Open a userland, set ID maps, populate "/", and spawn PID 1 with
   clone3(CLONE_INTO_USERLAND).
2. PID 1 watches /proc/self/ns/mnt via fanotify(FAN_REPORT_MNT |
   FAN_MARK_MNTNS, FAN_MNT_ATTACH).
3. Host prepares a mount via fsopen() / fsconfig(FSCONFIG_SET_USERLAND) /
   fsmount() (or a bind source) and creates the mountpoint with
   openat2(RESOLVE_IN_ROOT) + mkdirat().
4. Host attaches the mount via move_mount(..., MOVE_MOUNT_T_MNTNS); PID 1
   receives FAN_MNT_ATTACH and queries it with statmount().

WIRING
======

Experimental userspace integrations probe userns_set_idmap() and
userland_open() at runtime and fall back to
/proc/<pid>/{setgroups,uid_map,gid_map} and classic namespace cloning on
older kernels:

1. SystemD: atomic ID mapping via userns_set_idmap(), systemd-nspawn
   bootstrap via userland_open(), USERLAND_SHARE_NSFD,
   MOVE_MOUNT_T_MNTNS, and clone3(CLONE_INTO_USERLAND), plus live
   systemd-machined bind mounts and udev device hotplug.
   https://github.com/jarkkojs/systemd/commits/userland
2. Bubblewrap: opportunistic userns_set_idmap() and direct sandbox mount
   population via userland_open(), FSCONFIG_SET_USERLAND,
   MOVE_MOUNT_T_MNTNS, and clone3(CLONE_INTO_USERLAND) without
   pivot_root().
   https://github.com/jarkkojs/bubblewrap/commits/userland
3. Podman: opportunistic userns_set_idmap() and a built-in "userland"
   runtime (--runtime=userland, also used opportunistically for default
   pod infra containers) backed by userland_open(), MOVE_MOUNT_T_MNTNS,
   CLONE_INTO_USERLAND, waitid(P_USERLAND), and pidfd_send_signal().
   https://github.com/jarkkojs/podman/commits/userland

CHANGES
=======

v8:
- Pass MOVE_MOUNT_* flags to security_move_mount(), mediate
  MOVE_MOUNT_CLONE as MS_BIND | MS_REC in AppArmor, and enforce Landlock
  namespace restrictions on userland entry and sharing (Sashiko).
- Move USERLAND_ALL_FLAGS out of uAPI, rename USERLAND_CLOSE_ON_EXEC to
  USERLAND_CLOEXEC, drop unused userland_copy(), userland_exit(), and
  fsconfig_set_userland() code, and reset exec_state->dumpable whenever
  exec_state->user_ns originates outside the target user namespace
  (Sashiko, Askar Safin).
- Fix sys_userns_set_idmap() kernel-doc range syntax and document
  CLONE_INTO_USERLAND pre-execve() ptrace_may_access() isolation
  (Sashiko, Askar Safin).
- Route unshare() and setns() via ctypes for Python 3.9 compatibility,
  isolate /tmp mount propagation when running as root, and derive the
  E2BIG buffer size from SC_PAGE_SIZE in selftests/userland (Sashiko).

v7:
- Move userland_copy() outside tasklist_lock, loop in userland_waitid()
  across bootstrap retries, defer fsmount() may_mount() on
  userland_bound contexts, and clean up mount/idmap helpers (Sashiko).
- Move userland.rst prose into modular kernel-doc comments, document
  ->set_userland() in mount_api.rst, and harden selftests/userland for
  x32/i386, CONFIG_TIME_NS=n, and SOCK_SEQPACKET fd passing (Sashiko).

v6:
- Rename rootns to userland, replace ROOTNS_WAIT and ROOTNS_KILL ioctls
  with waitid(P_USERLAND) and pidfd_send_signal(), and add
  USERLAND_SHARE_NSFD plus security_userland_share().
- Gate FSCONFIG_SET_USERLAND on FS_USERLAND_MOUNT, pass
  USERNS_SETGROUPS_ALLOWED via syscall flags, bound userns_set_idmap()
  size to PAGE_SIZE, and tighten mount and pidns checks (Sashiko).

v5:
- Split standalone fd-based user and mount namespace setup ahead of core
  control object patches, and add userns_set_idmap() (Andy Lutomirski)
  plus MOVE_MOUNT_CLONE.

v4:
- Consolidate control syscalls into an anonymous-inode fd, add LSM hooks
  and bpf_lsm wiring, disallow CLONE_VM, and rewrite kselftests in
  Python (Sashiko).

v3:
- Replace MOVE_MOUNT_T_ROOTNS_ROOT with MOVE_MOUNT_T_MNTNS, add
  GET_NSFD ioctl, and support unprivileged FSCONFIG_SET_ROOTNS mount
  configuration (Andy Lutomirski, Sashiko).

v2:
- Rely on user_namespace ownership for setns() isolation and replace
  rootns_enter() with clone3() entry (Andy Lutomirski).

VERSIONS
========

v7: https://lore.kernel.org/linux-fsdevel/20261122193539.3334213-1-jarkko@kernel.org/
v6: https://lore.kernel.org/linux-fsdevel/20261122011809.2667684-1-jarkko@kernel.org/
v5: https://lore.kernel.org/linux-fsdevel/20261121000844.1863324-1-jarkko@kernel.org/
v4: https://lore.kernel.org/linux-fsdevel/20261119224312.1037966-1-jarkko@kernel.org/
v3: https://lore.kernel.org/linux-fsdevel/20261118193539.240065-1-jarkko@kernel.org/
v2: https://lore.kernel.org/linux-fsdevel/20261117231352.3816603-1-jarkko@kernel.org/
v1: https://lore.kernel.org/linux-fsdevel/20261117050841.3289652-1-jarkko@kernel.org/

Cc: bpf@vger.kernel.org
Cc: containers@lists.linux.dev
Cc: linux-api@vger.kernel.org
Cc: linux-arch@vger.kernel.org
Cc: linux-doc@vger.kernel.org
Cc: linux-fsdevel@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-kselftest@vger.kernel.org
Cc: linux-mm@kvack.org
Cc: linux-security-module@vger.kernel.org
Cc: Aleksa Sarai <aleksa@amutable.com>
Cc: Alexander Mikhalitsyn <alex@amutable.com>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>
Cc: Andy Lutomirski <luto@amacapital.net>
Cc: Arnd Bergmann <arnd@arndb.de>
Cc: Christian Brauner <brauner@kernel.org>
Cc: David Howells <dhowells@redhat.com>
Cc: Eric Biggers <ebiggers@kernel.org>
Cc: Georgia Garcia <georgia.garcia@canonical.com>
Cc: Giuseppe Scrivano <giuseppe@scrivano.org>
Cc: Hugh Dickins <hughd@google.com>
Cc: James Morris <jmorris@namei.org>
Cc: Jan Kara <jack@suse.cz>
Cc: Jeff Layton <jlayton@kernel.org>
Cc: John Johansen <john.johansen@canonical.com>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Josef Bacik <josef@toxicpanda.com>
Cc: Kees Cook <kees@kernel.org>
Cc: KP Singh <kpsingh@kernel.org>
Cc: Lennart Poettering <lennart@poettering.net>
Cc: Matt Bobrowski <matt@bobrowski.net>
Cc: Mickaël Salaün <mic@digikod.net>
Cc: Neal Gompa <neal@gompa.dev>
Cc: Oleg Nesterov <oleg@redhat.com>
Cc: Paul Moore <paul@paul-moore.com>
Cc: Pavel Tikhomirov <ptikhomirov@virtuozzo.com>
Cc: Serge Hallyn <sergeh@kernel.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Cc: Zygmunt Krynicki <zygmunt.krynicki@canonical.com>

Jarkko Sakkinen (29):
  userns: Factor out idmap validation and commit helpers
  userns: Add userns_set_idmap() system call
  arch: Wire up userns_set_idmap() system call
  mount: Add mnt_ns_get_root()
  mount: Enforce mount_too_revealing() for foreign mntns
  mount: Support MOVE_MOUNT_T_MNTNS in move_mount()
  security: Pass flags to security_move_mount()
  mount: Support MOVE_MOUNT_CLONE with MOVE_MOUNT_T_MNTNS
  apparmor: Mediate MOVE_MOUNT_CLONE as recursive bind
  userns: Factor out install_user_ns_cred()
  nsproxy: Expose create_new_namespaces()
  userland: Add core infrastructure
  userland: Track init lifecycle via copy_process() and pid_namespace
  userland: Add userland_open() system call
  userland: Add USERLAND_GET_NSFD ioctl
  userland: Add USERLAND_SHARE_NSFD ioctl
  exit: Support P_USERLAND in waitid()
  signal: Support userland fds in pidfd_send_signal()
  fork: Support CLONE_INTO_USERLAND in clone3()
  fs: Support FSCONFIG_SET_USERLAND in fsconfig()
  proc: Implement ->set_userland() fs_context operation
  ipc/mqueue: Implement ->set_userland() fs_context operation
  security: Add userland LSM hooks
  landlock: Enforce namespace use restrictions on userland
  bpf: Register userland LSM hooks
  arch: Wire up userland_open() system call
  docs: Document userland uAPI
  selftests/userland: Add userland test suite
  MAINTAINERS: Add entry for USERLAND

 Documentation/filesystems/mount_api.rst       |   32 +-
 Documentation/userspace-api/index.rst         |    1 +
 .../userspace-api/ioctl/ioctl-number.rst      |    1 +
 Documentation/userspace-api/userland.rst      |   77 +
 MAINTAINERS                                   |   11 +
 arch/alpha/kernel/syscalls/syscall.tbl        |    2 +
 arch/arm/tools/syscall.tbl                    |    2 +
 arch/arm64/tools/syscall_32.tbl               |    2 +
 arch/m68k/kernel/syscalls/syscall.tbl         |    2 +
 arch/microblaze/kernel/syscalls/syscall.tbl   |    2 +
 arch/mips/kernel/syscalls/syscall_n32.tbl     |    2 +
 arch/mips/kernel/syscalls/syscall_n64.tbl     |    2 +
 arch/mips/kernel/syscalls/syscall_o32.tbl     |    2 +
 arch/parisc/kernel/syscalls/syscall.tbl       |    2 +
 arch/powerpc/kernel/syscalls/syscall.tbl      |    2 +
 arch/s390/kernel/syscalls/syscall.tbl         |    2 +
 arch/sh/kernel/syscalls/syscall.tbl           |    2 +
 arch/sparc/kernel/syscalls/syscall.tbl        |    2 +
 arch/x86/entry/syscalls/syscall_32.tbl        |    2 +
 arch/x86/entry/syscalls/syscall_64.tbl        |    2 +
 arch/xtensa/kernel/syscalls/syscall.tbl       |    2 +
 fs/devpts/inode.c                             |    8 +-
 fs/filesystems.c                              |   15 +
 fs/fs_context.c                               |   21 +-
 fs/fsopen.c                                   |  125 +-
 fs/internal.h                                 |    7 +-
 fs/namespace.c                                |  374 ++-
 fs/pnode.c                                    |    7 +-
 fs/pnode.h                                    |    3 +-
 fs/proc/root.c                                |   26 +-
 fs/ramfs/inode.c                              |    2 +-
 include/linux/cred.h                          |    4 +-
 include/linux/fs.h                            |    1 +
 include/linux/fs_context.h                    |    6 +
 include/linux/lsm_hook_defs.h                 |   10 +-
 include/linux/lsm_hooks.h                     |    3 +
 include/linux/mnt_namespace.h                 |    2 +
 include/linux/nsfs.h                          |    1 +
 include/linux/nsproxy.h                       |    8 +-
 include/linux/pid_namespace.h                 |    4 +
 include/linux/sched/task.h                    |    6 +
 include/linux/security.h                      |   43 +-
 include/linux/syscalls.h                      |    5 +
 include/linux/user_namespace.h                |    9 +-
 include/linux/userland.h                      |  136 +
 include/uapi/asm-generic/unistd.h             |   10 +-
 include/uapi/linux/mount.h                    |    5 +-
 include/uapi/linux/nsfs.h                     |   46 +
 include/uapi/linux/sched.h                    |    5 +
 include/uapi/linux/userland.h                 |   57 +
 include/uapi/linux/wait.h                     |    1 +
 init/Kconfig                                  |   10 +
 ipc/mqueue.c                                  |   18 +-
 kernel/Makefile                               |    2 +
 kernel/bpf/bpf_lsm.c                          |   11 +
 kernel/cred.c                                 |   20 +-
 kernel/exit.c                                 |    4 +
 kernel/fork.c                                 |   85 +-
 kernel/nsproxy.c                              |   15 +-
 kernel/pid_namespace.c                        |    2 +
 kernel/signal.c                               |    4 +
 kernel/sys_ni.c                               |    4 +
 kernel/user_namespace.c                       |  459 ++-
 kernel/userland.c                             |  760 +++++
 mm/shmem.c                                    |    5 +-
 scripts/syscall.tbl                           |    2 +
 security/apparmor/include/mount.h             |    2 +-
 security/apparmor/lsm.c                       |    4 +-
 security/apparmor/mount.c                     |   12 +-
 security/landlock/fs.c                        |    3 +-
 security/landlock/ns.c                        |   63 +-
 security/lsm_init.c                           |    6 +
 security/security.c                           |   79 +-
 security/selinux/hooks.c                      |    2 +-
 tools/include/uapi/asm-generic/unistd.h       |   10 +-
 .../perf/arch/arm/entry/syscalls/syscall.tbl  |    2 +
 .../arch/mips/entry/syscalls/syscall_n64.tbl  |    2 +
 .../arch/powerpc/entry/syscalls/syscall.tbl   |    2 +
 .../perf/arch/s390/entry/syscalls/syscall.tbl |    2 +
 tools/perf/arch/sh/entry/syscalls/syscall.tbl |    2 +
 .../arch/sparc/entry/syscalls/syscall.tbl     |    2 +
 .../arch/x86/entry/syscalls/syscall_32.tbl    |    2 +
 .../arch/x86/entry/syscalls/syscall_64.tbl    |    2 +
 .../arch/xtensa/entry/syscalls/syscall.tbl    |    2 +
 tools/scripts/syscall.tbl                     |    2 +
 tools/testing/selftests/Makefile              |    1 +
 tools/testing/selftests/userland/Makefile     |    6 +
 tools/testing/selftests/userland/config       |   10 +
 .../testing/selftests/userland/test_smoke.sh  |   11 +
 .../selftests/userland/userland_cells.py      | 1103 +++++++
 .../selftests/userland/userland_test.py       | 2633 +++++++++++++++++
 91 files changed, 6240 insertions(+), 230 deletions(-)
 create mode 100644 Documentation/userspace-api/userland.rst
 create mode 100644 include/linux/userland.h
 create mode 100644 include/uapi/linux/userland.h
 create mode 100644 kernel/userland.c
 create mode 100644 tools/testing/selftests/userland/Makefile
 create mode 100644 tools/testing/selftests/userland/config
 create mode 100755 tools/testing/selftests/userland/test_smoke.sh
 create mode 100644 tools/testing/selftests/userland/userland_cells.py
 create mode 100755 tools/testing/selftests/userland/userland_test.py


base-commit: 822ba3a89c7896b26e4beb70e2ebffb881924dfe
prerequisite-patch-id: 6b9f0c26cb5c2290d5a2a78c18ccf225b09a6bbb
prerequisite-patch-id: 0f71199bbbbaf9fe1fa82afb1926b452c493532e
prerequisite-patch-id: 97be79eb77addef7282d5cb9966c4208cf0e965e
prerequisite-patch-id: 4517a290b914c1a79717aece49041479eca4b399
prerequisite-patch-id: 0b49963321abe30437c8e82ffd64fa235c9746bd
-- 
2.47.3


