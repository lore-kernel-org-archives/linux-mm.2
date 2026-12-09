Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2C609606B51B
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 14:54:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nBV3Eb6R
Received: by kanga.kvack.org (Postfix)
	id 5999B6B05CD; Wed,  9 Dec 2026 09:53:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 522A06B05CE; Wed,  9 Dec 2026 09:53:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3C3436B05CF; Wed,  9 Dec 2026 09:53:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D44E66B05CD
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:53:48 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id ABF5D1C32EA
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:53:47 +0000 (UTC)
X-FDA: 85524738894.18.F9F1194
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id 01B922000A
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:53:45 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nBV3Eb6R;
	spf=pass (imf31.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796828026;
	b=cu62j+VWCN8B55cmBO3sa7qi7FoTUUkoBIEwTYw0l0c8T4ZzosORZLXg2geqSbRPMeZtKR
	wS2hMOaxzJZo34CaV4xMGMmgwsv/oAa++XKm/QgB+nstOGYcfeGEWeisbfkhqqEJ1Kn7r8
	Zz4Ye0MxJ7UhiIZGuZaHi+jZJkhjx3g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796828026;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6KVD0cMIWR92CkXbNEihDBwgybSrScUQoCTKRJfQChc=;
	b=pjjgGHcddFe6qKpf2p8SAEpCRcor3DEZgbdtDlrGMT3m4NOIgfMmH5tu4D0GZRdFh3G4Of
	Om5e4JTG7nuAGGPo3RjJqhFOmRCznNh+7HpaXyoLnP0ULWplzXV6bicK2nkDjCIbS0qc9L
	cli99FxXkcJENsaHDanpEaDWShDPnCg=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nBV3Eb6R;
	spf=pass (imf31.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AACDE624F8;
	Wed,  9 Dec 2026 14:53:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E3BF1F00A10;
	Wed,  9 Dec 2026 14:53:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796828025;
	bh=6KVD0cMIWR92CkXbNEihDBwgybSrScUQoCTKRJfQChc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=nBV3Eb6RIcRnh1AK0xsbozvbt1SnKoATQr3eeTDfiQLtzC94DO4z/PErihH31XYJo
	 qTcGkKwEZUqT2H3vd/m5QBp5UGZrHOrt+K8UGit8EuR/F6pBU8gkwcPJwMApoPIGFj
	 NR9lh4jt2ruupG4wZRS99TGc+cDuQkNBRwYrEKZnCdpqpnVD+qMCMuleZM97IbDvgz
	 YAnA3Gs/lLeY10vePPcW4kg5yXS3l897cpmlvIR9q9ngWuJh4DXyWcXNBLLeBJAU0m
	 CgC37ZiN0N3tUOiEi7zs9NOCPRTRcUhZekOD+cT+MSNk2lRP8nkQlw8JanJWv3YPwC
	 htJZtHGpx4QDQ==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 09 Dec 2026 15:51:58 +0100
Subject: [PATCH RFC v3 15/26] tty: add no_tty_hangup() and no_tty_detach()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-work-exec-update_lock-v3-15-c581732d7247@kernel.org>
References: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
In-Reply-To: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Jann Horn <jannh@google.com>, 
 Linus Torvalds <torvalds@linux-foundation.org>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, 
 selinux@vger.kernel.org, Kees Cook <kees@kernel.org>, linux-mm@kvack.org, 
 linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, 
 David Hildenbrand <david@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=7211; i=brauner@kernel.org;
 h=from:subject:message-id; bh=NJqvXBqdMhmBMJVeBk1RGuapnB5yAS4aJb+4UUXhJ4w=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGWsrJNP3I78zRPBNyyqTVw8PNZCR6B7lUgi6Q
 vRVtQ8UPR2JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxlrKwAKCRCOsFbVPuyx
 LfTPEACdDJPUrQ1cg/9eBG5imtPiF1FZ3YKiORyIHutSWUy3cBTxoj8wNfkR3ReOlYFZWBNsaOk
 lj42IkHyepRiuTyr8nvFlMg2Zlm8RpIScbEKCNuO0DCGzxKPTmUNr476H8BGFTsMQTsxSq0yJsI
 Xtdf65Zz/euDl9m0J8Ab+z0Kl1nvGkO/rEISKI7UZZ7GAGVnbVOdWsAIcWMEn9aeAo2t4tPJq8z
 HZNJLOFyooVtbjSYXdjad4SwDDw8vCFFtwhCuO/eeI5c6TEurbNCoxgAZzK5OdxANZZ75H+YMZx
 fnqBMoky+vF65+hhaOJ1cT1JgM5xOTpStsiAxMUtmLrA58u12SgrS5jgi8VlfQ1DP4WWn6lBK6V
 tBfOLJiW/2bnp3r0kEeM8lR6gHVcHLzeXZcwcKw/uEUbeO+YcvNUTbzhyQztJj5i28LwAmDnM+u
 vF5Jaew3P10dxTm32M1hvA98bMNBeTyCkKvMplb4c8llp8yhQ4OV1xcPgCkjUrDBtySd64njkOX
 8V4IuK01FTTU25mTPoCLXxCvz9/aZxJVbCACx71zu1hyUfdDsakkqMgoHj+xDWm+3tXBF70ZX1g
 WYHMclqq5uliwxFYFDtjw9xdZAJvFtYtPwdc407VqWauiTbp6IaRPnEVukXAD7bgbO8eFoGGkOJ
 s6WVHKuXE/mDtJA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 01B922000A
X-Stat-Signature: wqqey8mhbqe7xi8pb7aoci1oc44396h1
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796828025-269084
X-HE-Meta: U2FsdGVkX19r5AvJAkfT7CP5RmwNQWTVeuAeG1xU7ToU3/lGIj+Cvsv4H4Nl0vJT76MhQmhiFsHImfj+4Huwj3haoNgb07bUczoJuXJqi0ZG3M4opndhyoIKBSzTG/c8L6/c45v1hOr/xIOO4W8ry2TujWlRl3JPB45CPXeMX2eGP2QGYwcrI6WhxryQpK0mRxFVVwW3frmFBm75IPD1jj4osdoonqOewq06Kb2cqwPhFgOLslM/1EZFegZY2mhnh82dd+AWx0M2Sh38FrUEV1sHJQbe2QjwnedzWGtFaRO4EJ/Kd1yAkvFRXjSdyG+XAD1lfIKT6PTd0hi8POAz4DWY8xlOvGS+FL3IrCOPCSOZen89M+YGbCp8GiCath9VC3jKHCo1I1ZbaSQkvUfAWhDet94FFkO1lZ+yidOG2A8Qx1FDjZwKDxSrD+YqQb5rP8DyZYPKh1iyj9G8KHAFGpFLitIDsdEEksbrOgCCXXEQghnIHMWxvW1qAFnFu5mPVH9Yzc97gNiU5ODj6F0GkaWoMl2qn3eW0/NfhmRvswlvfenNA/W8B6wBtuwA5t4GetE5g5FSWQ8EiC8K0olM+ns5SzvUsbMLIvuAQEfJ1X2HZdzXB6mX9zw0oxxvthNYfWZ7xDHeKVH+0AMs04Foq9sSZGQcEkyDBp760FAWCBpojVCEqNGeL524UMhYAegezfhlvM+pSDrLJGcbnDDdyz9rkPpxeg4IW7XHDq6xcFYAI4hjjwGgPtWYN8NJrjIqXt/zEg1bLWy4c4wm50HcqjGhPWFhO/W8uUsiRK+5H4CHHwy4M/8a3Fv6IfYvOBVURZKYL1r3HBdor2ohnwL4OnZiIul/amRM/XjgrSE0MQFHhQIrbilfrUWlkP0Pz734NsNkQ7lLHN8ijJf7S9tvzAGwAxNAxMC5ME9kxf5txHxtQhxSB0HSp8G+qVaXFGX3S7h+3K4/Wiyrx1XSE07
 t5psGKtP
 zozWL4B2OtB27xol0suHUE6kZa2QL+JDVT8Q051dy+JPecuDzIAbL6/K+3rX/hX3Sec6863d/ifhE0I1tJ+k0ohrGhLpit3fah1/lIkK9bYuh/Md6/2SpIWs516J7FnkwG0tY0KBSF/XT5oRG0VukQ3lYpcxOAliLSxjeR66bWPYjg8w+eUKgZ2yY4H5JyVI9dNI30qoYywVz1ooXum2aV/0vHdmlT4xkB8i3A1fe1FwazgYCHeAtISEughxLTFB8Xkkpm5DlPSezy2GW0tlrBTztx9BzKVdrFHllLhYBld1U6LP5hY9Qlz9/07xJyi7ct6MJrS2KMrXr0g5RS3mEeUiO3pnY72aIJCaenRrVa+ctAPK4vP4FMLtN52mkNy3v2QJD7KkInzRL/GBi/BRVwADrfGQ/mCJs+NHXLpms/mYjP82sElQt153c+5eSN5M0B7R6U/2db3GswsrYNjspE2LE0IdiKN9wE8wwm5K6bJdaGzCGF/jW+vZwHdGi2kbznFAWOrUuGsPNZCs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SELinux and AppArmor take the controlling terminal away from a task
that execs into a context that may not use it. They call no_tty() for
that with exec_update_lock held. For a session leader no_tty() sends
SIGHUP and SIGCONT to the foreground process group and then takes
tty_lock() to detach the terminal from the session.

tty_lock() is a mutex that tty_release() holds across the close method
of the driver. And tty_port_close_start() waits in there for the output
to drain, for up to 30 seconds by default. So everyone who needs the
exec_update_lock of that task waits for that as well.

The signals have to be sent where they are sent now. The task itself may
be in the foreground process group and its SIGHUP has to meet the signal
handlers that exec has just reset. But the terminal can be detached once
exec_update_lock has been dropped.

So allow to do no_tty() in two steps. no_tty_hangup() sends the signals
and doesn't sleep. no_tty_detach() detaches the terminal. A task that
isn't a session leader loses its terminal in the first step as that
doesn't need tty_lock(). no_tty_hangup() returns whether the second step
is needed.

Split disassociate_ctty() into the two halves for that. No functional
changes for the callers of no_tty() and disassociate_ctty().

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 drivers/tty/tty_jobctrl.c | 121 +++++++++++++++++++++++++++++++++++-----------
 include/linux/tty.h       |   6 +++
 2 files changed, 99 insertions(+), 28 deletions(-)

diff --git a/drivers/tty/tty_jobctrl.c b/drivers/tty/tty_jobctrl.c
index 37929fb56174..642bfe02417b 100644
--- a/drivers/tty/tty_jobctrl.c
+++ b/drivers/tty/tty_jobctrl.c
@@ -238,37 +238,15 @@ int tty_signal_session_leader(struct tty_struct *tty, int exit_session)
 	return refs;
 }
 
-/**
- *	disassociate_ctty	-	disconnect controlling tty
- *	@on_exit: true if exiting so need to "hang up" the session
- *
- *	This function is typically called only by the session leader, when
- *	it wants to disassociate itself from its controlling tty.
- *
- *	It performs the following functions:
- *	(1)  Sends a SIGHUP and SIGCONT to the foreground process group
- *	(2)  Clears the tty from being controlling the session
- *	(3)  Clears the controlling tty for all processes in the
- *		session group.
- *
- *	The argument on_exit is set to 1 if called when a process is
- *	exiting; it is 0 if called by the ioctl TIOCNOTTY.
- *
- *	Locking:
- *		BTM is taken for hysterical raisons, and held when
- *		  called from no_tty().
- *		  tty_mutex is taken to protect tty
- *		  ->siglock is taken to protect ->signal/->sighand
- *		  tasklist_lock is taken to walk process list for sessions
- *		    ->siglock is taken to protect ->signal/->sighand
+/*
+ * The first half of disassociate_ctty(): hang up the foreground process
+ * group of the controlling tty. Doesn't sleep unless @on_exit is set.
+ * Returns false if there's nothing left to detach.
  */
-void disassociate_ctty(int on_exit)
+static bool ctty_hangup(int on_exit)
 {
 	struct tty_struct *tty;
 
-	if (!current->signal->leader)
-		return;
-
 	tty = get_current_tty();
 	if (tty) {
 		if (on_exit && tty->driver->type != TTY_DRIVER_TYPE_PTY) {
@@ -297,9 +275,21 @@ void disassociate_ctty(int on_exit)
 			kill_pgrp(old_pgrp, SIGCONT, on_exit);
 			put_pid(old_pgrp);
 		}
-		return;
+		return false;
 	}
 
+	return true;
+}
+
+/*
+ * The second half of disassociate_ctty(): the tty stops being the
+ * controlling tty of the session and of its tasks. Takes tty_lock() and so
+ * may sleep.
+ */
+static void ctty_detach(void)
+{
+	struct tty_struct *tty;
+
 	tty = get_current_tty();
 	if (tty) {
 		unsigned long flags;
@@ -331,6 +321,39 @@ void disassociate_ctty(int on_exit)
 	read_unlock(&tasklist_lock);
 }
 
+/**
+ *	disassociate_ctty	-	disconnect controlling tty
+ *	@on_exit: true if exiting so need to "hang up" the session
+ *
+ *	This function is typically called only by the session leader, when
+ *	it wants to disassociate itself from its controlling tty.
+ *
+ *	It performs the following functions:
+ *	(1)  Sends a SIGHUP and SIGCONT to the foreground process group
+ *	(2)  Clears the tty from being controlling the session
+ *	(3)  Clears the controlling tty for all processes in the
+ *		session group.
+ *
+ *	The argument on_exit is set to 1 if called when a process is
+ *	exiting; it is 0 if called by the ioctl TIOCNOTTY.
+ *
+ *	Locking:
+ *		BTM is taken for hysterical raisons, and held when
+ *		  called from no_tty().
+ *		  tty_mutex is taken to protect tty
+ *		  ->siglock is taken to protect ->signal/->sighand
+ *		  tasklist_lock is taken to walk process list for sessions
+ *		    ->siglock is taken to protect ->signal/->sighand
+ */
+void disassociate_ctty(int on_exit)
+{
+	if (!current->signal->leader)
+		return;
+
+	if (ctty_hangup(on_exit))
+		ctty_detach();
+}
+
 /*
  *
  *	no_tty	- Ensure the current process does not have a controlling tty
@@ -348,6 +371,48 @@ void no_tty(void)
 	proc_clear_tty(tsk);
 }
 
+/**
+ *	no_tty_hangup	-	first step of no_tty() for a caller that can't sleep
+ *
+ *	A task that isn't a session leader loses its controlling tty right
+ *	away. A session leader only sends SIGHUP and SIGCONT to the foreground
+ *	process group. The tty stays the controlling tty of the session until
+ *	the caller calls no_tty_detach(). That has to happen before the task
+ *	returns to userspace.
+ *
+ *	no_tty_hangup() followed by no_tty_detach() is no_tty().
+ *
+ *	Locking: doesn't sleep.
+ *
+ *	Return: true if no_tty_detach() has to be called.
+ */
+bool no_tty_hangup(void)
+{
+	struct task_struct *tsk = current;
+
+	if (!tsk->signal->leader) {
+		proc_clear_tty(tsk);
+		return false;
+	}
+
+	ctty_hangup(0);
+	return true;
+}
+
+/**
+ *	no_tty_detach	-	second step of no_tty()
+ *
+ *	Finish what no_tty_hangup() started for a session leader: the tty
+ *	stops being the controlling tty of the session and of all its tasks.
+ *
+ *	Locking: takes tty_lock() and so may sleep.
+ */
+void no_tty_detach(void)
+{
+	ctty_detach();
+	proc_clear_tty(current);
+}
+
 /**
  *	tiocsctty	-	set controlling tty
  *	@tty: tty structure
diff --git a/include/linux/tty.h b/include/linux/tty.h
index 833bb7b97ceb..6cb68185c0df 100644
--- a/include/linux/tty.h
+++ b/include/linux/tty.h
@@ -344,6 +344,8 @@ void disassociate_ctty(int priv);
 dev_t tty_devnum(struct tty_struct *tty);
 void proc_clear_tty(struct task_struct *p);
 struct tty_struct *get_current_tty(void);
+bool no_tty_hangup(void);
+void no_tty_detach(void);
 /* tty_io.c */
 int __init tty_init(void);
 const char *tty_name(const struct tty_struct *tty);
@@ -366,6 +368,10 @@ static inline void proc_clear_tty(struct task_struct *p)
 { }
 static inline struct tty_struct *get_current_tty(void)
 { return NULL; }
+static inline bool no_tty_hangup(void)
+{ return false; }
+static inline void no_tty_detach(void)
+{ }
 /* tty_io.c */
 static inline int __init tty_init(void)
 { return 0; }

-- 
2.53.0


