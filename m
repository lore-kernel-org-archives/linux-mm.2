Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E28C8606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 19:15:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Gm6Us6k9
Received: by kanga.kvack.org (Postfix)
	id 5A30A6B05B7; Fri,  4 Dec 2026 14:15:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 553956B05B8; Fri,  4 Dec 2026 14:15:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 490B36B05B9; Fri,  4 Dec 2026 14:15:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 21C3D6B05B7
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 14:15:41 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 6FB0CC05AD
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 19:15:41 +0000 (UTC)
X-FDA: 85507254882.16.EE9609C
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	by imf24.hostedemail.com (Postfix) with ESMTP id EACBD180014
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 19:15:38 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=Gm6Us6k9;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf24.hostedemail.com: domain of reinette.chatre@intel.com designates 192.198.163.17 as permitted sender) smtp.mailfrom=reinette.chatre@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796411739;
	b=X874SiGUcNt6ICfbHRoUyJaseKb2rrh46drfwY8RqpFyvrUg164xSkXTTBHAtCNrF1pMpp
	UHo7eLPIOSQ3Xux4AIKJCqNDKnTA6DmBdWQRHYtvY7+dT0t+NpwhmPrmjlIs28GoccmYyT
	j05RMVK/YtPbhdJCbK5CemG3fL6ysg8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796411739;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YT3z3Ba2NX9DYf2HLhZjVgLUQblowgGaefz//8dsh8w=;
	b=D8wSNr65uOxb6qTCRHJw7dCPoTUHR1SloD8AndLwPhYmazLG3ZN8c7EaLRTHtaG1PyNMRm
	ujvFbEaDZMpQqnLRNrc0MhfbIoM13Nuxdr++g5rZX2FGSRjqAlfW3d7r5GFOtKD9ueryMR
	Ma4KvCe95DCQxRLPG7eLDYffR+xdtcA=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=Gm6Us6k9;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf24.hostedemail.com: domain of reinette.chatre@intel.com designates 192.198.163.17 as permitted sender) smtp.mailfrom=reinette.chatre@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796411739; x=1827947739;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=YT3z3Ba2NX9DYf2HLhZjVgLUQblowgGaefz//8dsh8w=;
  b=Gm6Us6k9JJp0G8PlzwAEibzmUV8zN/99R8VTsIgQUXi8roGjm5NQR38R
   EJhrpUGXPVm77uHvg1/nlDbTRSMYUWWqfl52BhoPUUyGBRMTH1HX+eH5p
   cLIR0fHTocNBSuDcYBMB2xjInf/D0yYGwTaxWYFKORSVuRO8t53VTLnN1
   6HyoZhPhqyhZ9DzlQFV0LZGOaGlmn7gSUjayTTVGlggwI4tAXw5g4PE3k
   xwrUw44idMl/awt12bOe0copmVqJmuLfRUVSyWUWD28kdOA2UKMDacz6r
   Xxy85zfGHzy3FC6AAsZ2xeVe4gAhexuAxVGEnrhiKEhC1c1jRTUsnsMov
   w==;
X-CSE-ConnectionGUID: 7TgbfnKmRPqWZEXVjeC/WQ==
X-CSE-MsgGUID: r8//E2nTSpSFJO7uU1rygw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5410898"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5410898"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 11:15:36 -0800
X-CSE-ConnectionGUID: C/AtTMA+TwCr5FEQ5u2/yQ==
X-CSE-MsgGUID: 4SHBtxpSRJWx0MA6U8xWIA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="15793150"
Received: from rchatre-desk1.jf.intel.com ([10.165.154.99])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 11:15:36 -0800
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
Subject: [PATCH v2 3/4] arm,x86/resctrl: Assert tasklist_lock is held when setting CLOSID and RMID
Date: Fri,  4 Dec 2026 11:15:15 -0800
Message-ID: <b0b5078b1511c0cc0ffbb3ed70bc7341e9090a53.1796411500.git.reinette.chatre@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796411500.git.reinette.chatre@intel.com>
References: <cover.1796411500.git.reinette.chatre@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: x6kgu9cnax7pps1yz3c3zyahcjadq5tm
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: EACBD180014
X-HE-Tag: 1796411738-929164
X-HE-Meta: U2FsdGVkX1/4hRx8olhNXJFqJDgE1qANGE/qTw2INDvKzLmMutibQF+ErQdmos32qTfbhZOLtgQu0a6ur6sQN0QbUDPgdSAY/GUdTxpwd7aLDqcMybwTwwYjV0xyJJNc+AKckCOHSxT8X/M6ZnCRTFf5blcK9Cb1TMPMLPN0q9JNC1VKd/O9DyHFvgAgC/a/zkEgUq4MA22Pp3kzMfV9pnvS90nEvWRuUvHlajg71jHOWtoh/v7XaJ8f8h72Yem+zcFWDI4JYCSyBb4eop3taRPJO3D6ZanvKOHjELjyfKKRNUt04GsAKmLVDanYQn8uZ84mIvLErodQD0BrLe6vnIJnooGu566gawK8sL4B+jckPPinYvARWIgFw7Ri/2bfxqakCPulE0rwh4xA0AwSW00vbSpfsrSwvHhfRf1UWGQusGxLNd4cytfc6tCYfwPcipV5CWYa2L9anpJzOZcX7PkBolExdUL1BGDsDAjkUCFxHLlD9R/dGJcDuqE6f+Wl/gB+sZWt8lYe/uxlY9EOzbEnGz7XY+fv1L22nMpoGeryjmbjHrcr9B5MJSl4ux/Ey9b8ZxxatUGxma87fQZOV47FFKo7hGc1QousDppVYdb2OtTZEW2xAwHTQIMIBXf68r+l0ddgIIpSqKzOXC/YOpGBhLx9GYMETmpGCmCCWGzy7BX//B+/9miPb04x/5UlXwVuisPtSjYNUdv5HrL8vqRTrc3QKri8WHkH4GyH77HEjbWi2cKKFyL6l0huSkC3Y4/K23w/X3ddiNXlJ9PSMo9zv5HIOPE2JCMDTM+kgf1SWUL7xsFioT75qsuUVgQkx0XXUO61NQs1FgJ8ZCkmVO7hDo7aR3Fe/S+kcQXnzV/YSaEl0ZuSqLpyOCfTfzGHkoe0Ia1P3g4H7mhkoI44PNk84gEHhwP/TrOb74f8w1CkDLSDmccu806JRJuQZf+3Pf+dy6eB1RqNZFDLRHk
 nygRtS2d
 v8y4MdfOIU/+XNEj0QHLJEx/lnFwpc+liPulNZWgWzAGufByNM/U5S2Todi3SBPw9nZwO/TnBEuzGIofMugeBD+GWFhT/3KgvGPPdJvjXxxCRYh9jbGZpsbsQtaxjr88fLmPabiYmmQvcQzS3TBGhgvyAecTZRdy/n5axP6KQYKsi7NZK09y5/25LHGR2c6euQr5ve6+v52r9plF6qanMSp9heqznscKjV+OUgLTn1/Vjn/5g+3KCgEE5HRU6r7Z57mFqhVXBWTo+RUrPqyZ3dIIbOgMado+0WXAyQ52zdbe0jFyNUo5TDPF5BUQHZUjuaO1JxBJzI6kv5NMupc/i47Q/9UBTLG0Z57a34saqlzR0izWmWWUooHTwOP5P+aQR5dWNc4X055Vhb/NSRABqVDJZhZ3hVos/yk25sxGzfD741oSzHBLmtOMq3BrhsNadW+4NfAA1QFxOUpgilzKSqal5rrcM7Uw9OUE5fHkghbqCZBc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

resctrl_arch_set_closid_rmid() assigns a task's CLOSID and RMID. All of
its callers hold tasklist_lock for read, which is what lets
resctrl_copy_process() read both values as intended.

Each architecture declares resctrl_arch_set_closid_rmid() itself, so
there is no shared declaration in which to record that requirement.
Record it in the implementations instead.

Signed-off-by: Reinette Chatre <reinette.chatre@intel.com>
---
 arch/x86/include/asm/resctrl.h | 4 ++++
 drivers/resctrl/mpam_resctrl.c | 2 ++
 2 files changed, 6 insertions(+)

diff --git a/arch/x86/include/asm/resctrl.h b/arch/x86/include/asm/resctrl.h
index 199ca9af0089..48bf22fb6b47 100644
--- a/arch/x86/include/asm/resctrl.h
+++ b/arch/x86/include/asm/resctrl.h
@@ -5,9 +5,11 @@
 #ifdef CONFIG_X86_CPU_RESCTRL
 
 #include <linux/jump_label.h>
+#include <linux/lockdep.h>
 #include <linux/percpu.h>
 #include <linux/resctrl_types.h>
 #include <linux/sched.h>
+#include <linux/sched/task.h>
 
 #include <asm/msr.h>
 
@@ -149,6 +151,8 @@ static inline void resctrl_arch_set_cpu_default_closid_rmid(int cpu, u32 closid,
 static inline void resctrl_arch_set_closid_rmid(struct task_struct *tsk,
 						u32 closid, u32 rmid)
 {
+	lockdep_assert_held(&tasklist_lock);
+
 	WRITE_ONCE(tsk->closid, closid);
 	WRITE_ONCE(tsk->rmid, rmid);
 }
diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
index 5468367776e2..a5f66bf761c2 100644
--- a/drivers/resctrl/mpam_resctrl.c
+++ b/drivers/resctrl/mpam_resctrl.c
@@ -332,6 +332,8 @@ void resctrl_arch_sync_cpu_closid_rmid(void *info)
 
 void resctrl_arch_set_closid_rmid(struct task_struct *tsk, u32 closid, u32 rmid)
 {
+	lockdep_assert_held(&tasklist_lock);
+
 	WARN_ON_ONCE(closid > U16_MAX);
 	WARN_ON_ONCE(rmid > U8_MAX);
 
-- 
2.56.0


