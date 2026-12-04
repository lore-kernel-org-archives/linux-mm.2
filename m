Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7CD2E606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 19:16:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Yxh7PKqr
Received: by kanga.kvack.org (Postfix)
	id 861366B05B9; Fri,  4 Dec 2026 14:15:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 812426B05BA; Fri,  4 Dec 2026 14:15:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6DA3B6B05BB; Fri,  4 Dec 2026 14:15:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 3773D6B05B9
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 14:15:47 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 8FB6AC05AF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 19:15:41 +0000 (UTC)
X-FDA: 85507254882.02.639740C
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	by imf23.hostedemail.com (Postfix) with ESMTP id 63D18140007
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 19:15:39 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=Yxh7PKqr;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf23.hostedemail.com: domain of reinette.chatre@intel.com designates 192.198.163.17 as permitted sender) smtp.mailfrom=reinette.chatre@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796411739;
	b=QkT5KDx7QKX2CQX7n4CeEQzul0oAfAjig/a+yx6Tvs93hYPrI3yqRLsH/8P4lRVxKz6F3E
	WmU8DpgI9lhsVmqLfccbA4JnD8oYm2PLL+ALXkD4gifmfrupzJVPI6mIago7L6c1N/6iol
	OXdZkcdgiYojvHuoEBuB2XLeT1BwDRI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796411739;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=koGAWTzG3QvqoEHiFJ171e3pIyuZJND2OUk1ioy4w1o=;
	b=bfJKuA/H3FF06BLYblbn2Mm/ZZESrsWqUUSU9lgbk61tK2npS5fVeaqpDqynTg+qIp1JNZ
	Kz6gYUNJ3YVwuhAXqimdy4iLnOztwiaUMbx+UfMqtc8PWTAZkY8H+/uScHHSyt1QIgp4Xt
	7CsjYMHWkDs3jqkQeP2Tbvs32LCoKZg=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=Yxh7PKqr;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf23.hostedemail.com: domain of reinette.chatre@intel.com designates 192.198.163.17 as permitted sender) smtp.mailfrom=reinette.chatre@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796411739; x=1827947739;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=koGAWTzG3QvqoEHiFJ171e3pIyuZJND2OUk1ioy4w1o=;
  b=Yxh7PKqrx4Va7WgtKxn9e0a9mpMY867ueiCmlrJPfUugfx/Ffv6s1Zpg
   BEuEpnc1EvpSHuR1EHB9eUb/yd/Mdjp9FRzuO3qhwVKsOX99EP8KhQdIQ
   kG9wAI/UgqblNWURMRV2Go8Efp+4/es8zSMareIUTlkqScOOvW07y1K3d
   vKJ9v81dJlpWtSrUS0hyKMue6ABlaK1gVyrX0eeAZqe41fMDcgQcDRuyQ
   vkyS8OOywuFaix0Jnv1DepmDYS6GHiYkPyKu6pgqWzC/ba4PfxPN2yGCh
   w9H6T9WaLZKs6kQJqmDSRDZ7ny60edRCDhMpdHtvnkJ9pUPkM3DagA6ix
   w==;
X-CSE-ConnectionGUID: 4M7KaBeFRdOAQM0z8kWPDw==
X-CSE-MsgGUID: TdLYyDelT3GaBcAEt551xg==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5410914"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5410914"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 11:15:37 -0800
X-CSE-ConnectionGUID: Gp7DGBjUQOaKYR3ImO+MCA==
X-CSE-MsgGUID: bS25EWSrRMufTdExDDcmGg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="15793153"
Received: from rchatre-desk1.jf.intel.com ([10.165.154.99])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 11:15:37 -0800
From: Reinette Chatre <reinette.chatre@intel.com>
To: kees@kernel.org,
	mingo@redhat.com,
	peterz@infradead.org,
	juri.lelli@redhat.com,
	vincent.guittot@linaro.org,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	david@kernel.org,
	ljs@kernel.org,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	surenb@google.com,
	mhocko@suse.com,
	tony.luck@intel.com,
	ben.horgan@arm.com,
	bp@alien8.de,
	tglx@linutronix.de,
	dave.hansen@linux.intel.com,
	Dave.Martin@arm.com,
	james.morse@arm.com,
	babu.moger@amd.com,
	fustini@kernel.org,
	jedrzej.wasiukiewicz@intel.com
Cc: fenghuay@nvidia.com,
	peternewman@google.com,
	yu.c.chen@intel.com,
	x86@kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	patches@lists.linux.dev,
	reinette.chatre@intel.com
Subject: [PATCH v2 4/4] NOT_FOR_INCLUSION: selftests/resctrl: Tasks keep using removed RMID after fork() reproducer
Date: Fri,  4 Dec 2026 11:15:16 -0800
Message-ID: <78cea45bb6a09a092bf1ca48b582843fdac627e7.1796411500.git.reinette.chatre@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796411500.git.reinette.chatre@intel.com>
References: <cover.1796411500.git.reinette.chatre@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: gjogd5h7thbg5zen6my89ez7hbkghz4j
X-Rspamd-Queue-Id: 63D18140007
X-HE-Tag: 1796411739-160396
X-HE-Meta: U2FsdGVkX1/4QOj9weDSmfj1PnBFBjWH7FHns6Eimq9SBzdICrPjWNf0grCoaCY/mZ9g+6MNOpPWdgpDxQSQuSjEFoIJm4/qs/qf2L964tPG93RwYe2J3mcx+7VpspNU0YGqkJ9+Gba466D8VGCdZnSJWb1IwZWHDcmXFR2tMceBTaddMNqj3tJEXw1VKZbQc2qGN5Uj8RUDtVvL9XXZssUL/alLGtstaJd51YefnmemmqwmzUCR91XO0esiU9OrBPIVTOGV3XJ2zjq66aZNKKkc3+MIFgZ6QYooR4xo5DyTHnGUFam/l4eCrrochAa4xJUCk8GaOH40jU73Qx2kq+1N9Mq/vOshga0G39KO0NVWOzLxYxSvryzpmP1kuPcs/+m2gKWYXHe8qDps8/3s0NufKDZeW9pvDzwPjnOaOzdcAx14F5hwGBqi883bQI6UbcDsPLEes/FbYbhpwLQxGN904Sc5aTDPulFgBg93wNB7u7bRpnpZPSP63RX5+0Y1/5Y+yJ6MtoNmgFe34DlnpK1D/vJASGSotUSTHVVKSmkL9WsQME9WQDPKyt5KdE3o4abzioHlaYxynvXxHb5IvoC0tk9MDdWBJeJNgTrmgCtKnpaI9kImhdPz7BOVWjYTbLfX5ilS3LdVUYx+DP25ssr3ILIP/JnrgyS7KeC8AZ+UX8IbEShkpVWMpckBBmtuBNKm1oFDo7hblgjxq6yObU+hVYHvCjaZ9kdJXhSkhLYpSZtYeu/7STWZ/T9+1iZUSMOP0E8GS0IbriuSl/eeA23UDI58iA+Nek8zmNOWTrjIIwOfwySEu8X23rJeyuJHa6v2GDdJqKIQ4LGhKvRqf7O/x7FaLTsHJ+llQ+1r6HxXNlIyB22F10defEWLK3J/kzus5e1KcsCHxoTDDuAzjcAXuaxkJzyCXeOnzg6Xh1zhp9pa5RT0eyeBfecId5S7gw+mziuwqfW+IQWP7Cy
 YUUYWD2d
 UeUtJMplvStWRNuZKpEteGoN5b3JOeCdQoxjAv8OjFS1P4xHdW0Vvju4oaKxzaJ0r5CNHUwLknSX5XY5tPg4ZkhvsCnTmVCSRRT0+Ou0FdCfKuIhvrZLGzaADsaAgwSdyb5aX3MG23beDn5anXrS1KMzPD0enyIz5Tkd1hdb81ixnJgxc1RVgG1MndUUdI0Qzm94dLIwAwnlhm/toWA2TeH2YFmJY9W1z4hHppSrkdANO77qDnSwFP7lmP4wAr7ZNr5Q2t1Uelem5gFiDK2ALfV06ZPs4EV2H2HMQvsU1tPwTx3U+kfSBw58dQlPhgOoLuEqszxnnqIwcVPT4DQpvtrYQQRTLi158+GhV9T3jmx9+3LAq1AGNZGRFHmENqwZ7aLgvt7ec/r6d2AUW5P75eFXgVcD/SKswq2PQhN6cAC2Il27LETzQeclCItDK2dKklIpSfc++jcI/IWfQa0gtA8ufMg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jedrzej Wasiukiewicz <jedrzej.wasiukiewicz@intel.com>

Introduce stray_tasks_repro.sh that demonstrates how a task forked while
its monitor group is being removed may continue to use the removed RMID.

What this script does:
  1. Starts 8 processes inside a new monitor group "m" that fork sleeping
     children as fast as they can.
  2. Removes "m" while they are forking.
  3. Creates new monitor groups until no RMID is free, so the RMID freed in
     step 2 gets a new owner. Nothing is ever moved into these groups.
  4. Reports every task found in them. Each one carries the removed group's
     RMID and is a stray. The expected result is none.

To avoid the freed RMID landing in limbo, the script requires that LLC
occupancy monitoring is disabled (on x86, boot with "rdt=!cmt").

Example of issue encountered:

  monitor groups created: 566, stopped on: No space left on device
  tasks in new monitor groups (expect none): 1
  /sys/fs/resctrl/c/mon_groups/n565/tasks
  RESULT: 1 stray task(s) kept the removed group's RMID

See script header for more detail.

Signed-off-by: Jedrzej Wasiukiewicz <jedrzej.wasiukiewicz@intel.com>
Signed-off-by: Reinette Chatre <reinette.chatre@intel.com>
---
All issues reported by sashiko [1] are valid for a script intended for
inclusion, which this is not. There is currently no plan to integrate
this script with the kselftest harness. Supporting only the English
locale is acceptable, as is exiting with a few harmless sleep processes
left in ps for up to 20 seconds.

[1] https://lore.kernel.org/linux-mm/sashiko-outbox-227266@kernel.org/
---
 .../selftests/resctrl/stray_tasks_repro.sh    | 122 ++++++++++++++++++
 1 file changed, 122 insertions(+)
 create mode 100755 tools/testing/selftests/resctrl/stray_tasks_repro.sh

diff --git a/tools/testing/selftests/resctrl/stray_tasks_repro.sh b/tools/testing/selftests/resctrl/stray_tasks_repro.sh
new file mode 100755
index 000000000000..42f65d7d7bb4
--- /dev/null
+++ b/tools/testing/selftests/resctrl/stray_tasks_repro.sh
@@ -0,0 +1,122 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0-only
+#
+# resctrl: a task forked while its monitor group is being removed keeps the
+# removed group's RMID.
+#
+# rdt_move_group_tasks() moves a removed group's tasks to the parent group
+# under read_lock(&tasklist_lock). That lock only delays a new child from
+# joining the task list. The child copies its parent's closid/rmid earlier,
+# in dup_task_struct(), without the lock. A child whose fork() is in flight
+# when the walk starts therefore joins the list afterwards with the removed
+# group's RMID, and is never moved.
+#
+# What this script does:
+#   1. Starts 8 processes inside a new monitor group "m" that fork sleeping
+#      children as fast as they can.
+#   2. Removes "m" while they are forking.
+#   3. Creates new monitor groups until no RMID is free, so the RMID freed in
+#      step 2 gets a new owner. Nothing is ever moved into these groups.
+#   4. Reports every task found in them. Each one carries the removed group's
+#      RMID and is a stray. The expected result is none.
+#
+# Requirements: bash, root, resctrl mounted with monitoring, and the L3
+# occupancy event (llc_occupancy) off. Memory bandwidth events (mbm_*) are
+# enough.
+#   mount -t resctrl resctrl /sys/fs/resctrl
+# With llc_occupancy a freed RMID waits in "limbo" until the cache lines tagged
+# with it are gone, so it may not be reused and the race cannot be seen. Without
+# that event a freed RMID is reusable at once. To turn the event off, boot with
+# the kernel parameter rdt=!cmt. The script refuses to run when llc_occupancy is
+# listed in info/L3_MON/mon_features.
+#
+# Output (example of a hit):
+#   monitor groups created: 566, stopped on: No space left on device
+#   tasks in new monitor groups (expect none): 1
+#   /sys/fs/resctrl/c/mon_groups/n565/tasks
+#   RESULT: 1 stray task(s) kept the removed group's RMID
+#
+# The race is probabilistic: run it several times. "no stray this run" is not
+# a pass. If the run stops on anything but "No space left on device", the
+# freed RMID was never reused, so strays cannot be seen. The script then
+# reports RESULT: INCONCLUSIVE and the run counts as no data.
+#
+# Side effects: creates and removes the control group "c" and its monitor
+# groups (it refuses to run if "c" exists) and starts thousands of short-lived
+# sleeping processes. Other resctrl groups are not touched, but while the RMID
+# pool is full anyone else creating a monitor group gets ENOSPC.
+
+R=/sys/fs/resctrl
+C=$R/c                      # control group used for the test
+M=$C/mon_groups/m           # monitor group that gets removed
+MF=$R/info/L3_MON/mon_features
+
+[ "$(id -u)" = 0 ] || { echo "run as root"; exit 1; }
+[ -f $MF ] || { echo "resctrl with monitoring is not mounted at $R"; exit 1; }
+if grep -q llc_occupancy $MF; then
+	echo "llc_occupancy is enabled: freed RMIDs can sit in limbo."
+	echo "Boot with the kernel parameter rdt=!cmt."
+	exit 1
+fi
+[ ! -e $C ] || { echo "$C already exists, remove it first"; exit 1; }
+
+FORKERS=()                  # PIDs of the forker processes
+KIDS=""                     # PIDs of their children
+
+# Runs on every exit, including Ctrl-C: stop all test processes and remove the
+# test groups.
+cleanup() {
+	trap - EXIT INT TERM
+	[ -n "$KIDS" ] || [ ${#FORKERS[@]} -eq 0 ] ||
+		KIDS=$(pgrep -P "$(IFS=,; echo "${FORKERS[*]}")")
+	[ ${#FORKERS[@]} -eq 0 ] || kill "${FORKERS[@]}" 2>/dev/null
+	[ -z "$KIDS" ] || kill $KIDS 2>/dev/null
+	sleep 1
+	rmdir $C/mon_groups/* 2>/dev/null
+	rmdir $C 2>/dev/null
+}
+trap cleanup EXIT
+trap 'exit 130' INT TERM
+
+mkdir $C $M || { echo "cannot create $C and $M"; exit 1; }
+
+# 8 forkers. Each joins c, then m, and then forks in a loop: a sleeping child
+# that lives 20 s, plus a very short one that keeps the fork rate high.
+for i in 1 2 3 4 5 6 7 8; do
+	( echo $BASHPID > $C/tasks; echo $BASHPID > $M/tasks
+	  while :; do sleep 20 & sleep 0.0003; done ) &
+	FORKERS+=($!)
+done
+sleep 0.3                   # let them start forking
+
+# The race window is while this walks the task list.
+rmdir $M
+
+# Remember the children for cleanup, then stop the forkers. The children stay.
+KIDS=$(pgrep -P "$(IFS=,; echo "${FORKERS[*]}")")
+kill "${FORKERS[@]}" 2>/dev/null
+sleep 2                     # let forks that are still in flight finish
+
+# Take every free RMID. Stop on the first error, normally ENOSPC (pool full).
+n=0
+while err=$(mkdir $C/mon_groups/n$n 2>&1); do n=$((n+1)); done
+echo "monitor groups created: $n, stopped on: ${err##*: }"
+
+# Nothing was ever put into n*, so any task listed here is a stray.
+strays=$(cat $C/mon_groups/n*/tasks 2>/dev/null | wc -l)
+echo "tasks in new monitor groups (expect none): $strays"
+if [ "$strays" -gt 0 ]; then
+	grep -l . $C/mon_groups/n*/tasks        # which group holds them
+	echo "RESULT: $strays stray task(s) kept the removed group's RMID"
+	exit 0
+fi
+
+case $err in
+*"No space left"*)
+	echo "RESULT: no stray this run, run again"
+	exit 0 ;;
+esac
+
+# Not ENOSPC: the pool was never full, so the freed RMID was not reused and a
+# stray cannot be seen in this run.
+echo "RESULT: INCONCLUSIVE, the freed RMID was never reused (${err##*: })"
-- 
2.56.0


