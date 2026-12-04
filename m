Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 51E3B606A335
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 19:15:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CQKsWtpT
Received: by kanga.kvack.org (Postfix)
	id A83FD6B05B5; Fri,  4 Dec 2026 14:15:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A0E0D6B05B6; Fri,  4 Dec 2026 14:15:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8D5286B05B7; Fri,  4 Dec 2026 14:15:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1ACC76B05B5
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 14:15:40 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 354A61A04AA
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 19:15:39 +0000 (UTC)
X-FDA: 85507254798.02.58A4A91
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	by imf23.hostedemail.com (Postfix) with ESMTP id 116AE14000D
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 19:15:36 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=CQKsWtpT;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf23.hostedemail.com: domain of reinette.chatre@intel.com designates 192.198.163.17 as permitted sender) smtp.mailfrom=reinette.chatre@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796411737;
	b=dmAbGYcCIhPh89VpxQVVxM6tkZIeIQeQ3tCPTcDuhpM2OXO5mFayq+6cXtlpCpIFPH+6lu
	Z7P6xtGVClmOok53uhqJdtFGEG+FpnXiXbhqLGjerIc4SXU24UhCTXl17d/0AYR3VE0ewS
	Gox6ykrwf8W1q2ISa/4/kc8L9cIYs90=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796411737;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=u+TjyNiIovMG9Nu8mHvAZGnoLGz8sDS8E3/tvjo2Vj8=;
	b=B3WmmAEq/z09TJ841/SVneADmgefrDLDJa2mU6yYnPqckIHA2LOzEQ4UqyEfiD/B/YmlRa
	Zxx/8K8qRh/TeMDbhJDroCHkTb3UjijiXhHaHBmNwVMdbpljs4plDfZ42CgyJ70IQPlDEg
	Q8XlutbYtpwbwWCQL5RVxtUrNdDnC7I=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=CQKsWtpT;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf23.hostedemail.com: domain of reinette.chatre@intel.com designates 192.198.163.17 as permitted sender) smtp.mailfrom=reinette.chatre@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796411737; x=1827947737;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=u+TjyNiIovMG9Nu8mHvAZGnoLGz8sDS8E3/tvjo2Vj8=;
  b=CQKsWtpTA2tFW8SfRFNpcv8Pic9Yx3ghH3VQllGNTYzZth/w5O++bAAs
   y47+Ihzhe9EfjYD6BfDvmYcIjixKvVntX2ZyadDPgeQYHw+fRLQQ1xrM4
   n043dlYlx1z2r5s+XVwsxfrcukXqoTV6tlf/Yk8e5anp3mx+pJTFsek0c
   sIZ5391Q4rykjlzpFWRmN6K1YoBPu0c85R+TWQlOgNp2353XGgkly3C8w
   f05KiiHuxJt7ytUvhOyY2q12vGhOUYPTRYOgncHzIgFD/6tkq7BzRawtj
   tB1fG5o7M8efbo/i2e5DGFpEeF/sI4bjZIoRnwlzeATMy4p68x7SBqqTq
   g==;
X-CSE-ConnectionGUID: MYi7/BuBSxy2ggeyeYgLUw==
X-CSE-MsgGUID: RFYvRDHSQqKUTJp43I7HQA==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5410865"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5410865"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 11:15:35 -0800
X-CSE-ConnectionGUID: p3G8j8XaSTunik9CE2B8cQ==
X-CSE-MsgGUID: O0Cl5SbKQ5edXazC9p0Mrg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="15793138"
Received: from rchatre-desk1.jf.intel.com ([10.165.154.99])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 11:15:35 -0800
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
Subject: [PATCH v2 1/4] arm64: mpam: Remove unneeded include of linux/arm_mpam.h
Date: Fri,  4 Dec 2026 11:15:13 -0800
Message-ID: <682cac9ba0f6fc9d0639f84498cbce4e5a256b28.1796411500.git.reinette.chatre@intel.com>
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
X-Stat-Signature: 775u6pby99jaqkh38w1jygjcybp7cpkq
X-Rspamd-Queue-Id: 116AE14000D
X-HE-Tag: 1796411736-813663
X-HE-Meta: U2FsdGVkX19uyArkebmhQuiFdkCbBGKHMqbFmvnZBH7iZwbJ0VXjuz2yDzg//amriVkUS36dMvluXwY3LaAteakNAUJRpzPP3yXiB9KILDzDhkBM7M4D0aC5ycS+9ciukRz8iusMn2YHuH+ABIIyMVm5Ei0j0DEcwuMT5Ud/Sg0ferSJ0UBT0+pTOXpbZdW/oAGZ2oCE5YmlJLqY7IioHU1Z91qouMQWWiTMa5Y1Ik4Rdd3CB9pnlfma20+69mzqj4hkvNt8kTFCw62+KfxL3giNI60jV4/XaZW08xerq83/f+Fgv0sU1kGl7JglKc2NRk0Ji6U4W24ZacEZBr9zVEW10VszAl+rB/OSwBy7Cj8wBTTd1vGnJPJScxUU7+T8hghSN33kP4N9wA9qugevdCHKdr8bjGr5+p1Ta0bUJlBuGkV1sZTWu7mrCGYm1Qa2XDyReMxtuspMuZ3SW59MEY79OskV51LxYgTUUoaeWZOX3wmBlVB2aPcfx74lx8GL2d+DOc2Vml5yQAD4p5NBhD4tOSvMBiBaCpze0zevt1lwDvJeZj7SXFDM4gFOMYAfOvXTj+e3UAH44nvfvANVf0SNOmS11tpogFKpXC+WNjRhSgYAJNN2iROCsIVWQE3lvVb0tnjkHJRkbfDrLiUdbxJq2/pCWkvkqyciDZUtnStyirSe4R7POHRxvqik4TsvETfwymScuxhqJ9xacXMzBVsoyHFWbnchjTPFXTxPJU2nhsyeTtsg7Lye22s3FPuG2FclDTS8zsjY6RHAvORvPWj7OHB7w+YPo76q+wN5Gp7mU6F4Hj5zK0dU1Akgy8PIKBlREtEdI/rsehIHtV6Yn6bVYWoUjXomowEnw2jR33VlXfmhpdo8s36DoMFObTwcmbajurFZBWFpOqvXT+ecKpHk/dyIRci3XbXv4sLhjcGOWyzeqIQFSTjKB3J4f2mxQUhFqDlUVqOZE+xhH1n
 MPPTSxu1
 rmQ+eonGPRFVQ8MVxvaFfJyIoHJh2jlrwHVpeBC9JDIuRCc9qlgWJEPtmG/fdKXgN9kk+t+CrtGjOjGIQ5oNoREoDvvw4p+kmM1IktRwAydXvUw/VODeWq+I+/6dRWC4hnKQ0aoSl5a0ZjfRbTOQ3IWDonf/B4nVfsRaDrAvgs9/nF00fdQu582GKPw2Y5SfkXd5MRrfEV2zm4ML3lAn54qNpHDMlgHN46Ziqh92vWQ0+KQ2yFOK9/swMqjBEzYm4OJoXdmfz0OReVyidfmMXmI+wAs9yp4Or4BEIv7lQCd1sdt94SIUApdB50CuwrM+4afZSZzIn4y0EGcDpC1NtVyinHcTp7dENGvvp4r+KeXUiobv5/4gNsvSulSKpMCE2vwnGh3x9HeN6vkBgbyTT4QcadFJw0enl3ZSvLylKEZr2zOf1xD57NhEFYGDzWBEJllmztbqh2foFg83b5u/IMKde5bzE0IT64cx0EWvk2W2UNtfUV7FXHiGWCGPWtlLsDiiX
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

asm/mpam.h includes linux/arm_mpam.h but uses nothing it declares.
Every file that relies on linux/arm_mpam.h includes it directly.

Remove the include so that linux/arm_mpam.h can include asm/mpam.h, in
preparation for using the task MPAM accessors from linux/arm_mpam.h.

Suggested-by: Ben Horgan <ben.horgan@arm.com>
Signed-off-by: Reinette Chatre <reinette.chatre@intel.com>
---
Changes since RFC:
- New patch.
---
 arch/arm64/include/asm/mpam.h | 1 -
 1 file changed, 1 deletion(-)

diff --git a/arch/arm64/include/asm/mpam.h b/arch/arm64/include/asm/mpam.h
index 70d396e7b6da..05aa71200f61 100644
--- a/arch/arm64/include/asm/mpam.h
+++ b/arch/arm64/include/asm/mpam.h
@@ -4,7 +4,6 @@
 #ifndef __ASM__MPAM_H
 #define __ASM__MPAM_H
 
-#include <linux/arm_mpam.h>
 #include <linux/bitfield.h>
 #include <linux/jump_label.h>
 #include <linux/percpu.h>
-- 
2.56.0


