Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2802C606A339
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 01:50:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=okL+9OeC
Received: by kanga.kvack.org (Postfix)
	id 1E4D86B05B1; Tue,  8 Dec 2026 20:50:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 194EC6B05B2; Tue,  8 Dec 2026 20:50:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0AAFD6B05B3; Tue,  8 Dec 2026 20:50:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id DBD436B05B1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:50:30 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 4EE3C160161
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:50:30 +0000 (UTC)
X-FDA: 85522765020.19.7C21991
Received: from smtpbgsg2.qq.com (smtpbgsg2.qq.com [54.254.200.128])
	by imf17.hostedemail.com (Postfix) with ESMTP id E146D40007
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:50:26 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=uniontech.com header.s=onoh2408 header.b=okL+9OeC;
	dmarc=pass (policy=none) header.from=uniontech.com;
	spf=pass (imf17.hostedemail.com: domain of zhaozhengzhuo@uniontech.com designates 54.254.200.128 as permitted sender) smtp.mailfrom=zhaozhengzhuo@uniontech.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796781028;
	b=XCBwUEzDmMsLqA/rhZtU5NCtydUZgmNfwStLcrJvcX1+f821YoffBAWRutT2oA1B898VEk
	7THV63Wt9mVPatYC6ZE8yKOC9eAwFriqyD+iq1TxTTKocXjAjM9vOqhVkTOaluvf39lANo
	pyStPwImJaYoB6E67I4USP/cLwFN+nA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796781028;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=HWEkDhQ4QyxAHsUXjz9S4QyB6eZ4nRnfNeF48nR2l0M=;
	b=o4d5/0D79d6s5TyJH0ImkKp8Q9yLZsYZjEhL5RzwjfPLOaoB9DIUQiW6dqZALfuHYQy+oy
	ScxgykC/37Hewws3gi72PTAVQaU2wdaAyYVRDcFNt5zcZXELohu7pcbQTJvi2Lm4fCuH+B
	X6cQCG76mOQ6a2UHHhfwHrvg1n3EjXI=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=uniontech.com header.s=onoh2408 header.b=okL+9OeC;
	dmarc=pass (policy=none) header.from=uniontech.com;
	spf=pass (imf17.hostedemail.com: domain of zhaozhengzhuo@uniontech.com designates 54.254.200.128 as permitted sender) smtp.mailfrom=zhaozhengzhuo@uniontech.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1796780977;
	bh=HWEkDhQ4QyxAHsUXjz9S4QyB6eZ4nRnfNeF48nR2l0M=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=okL+9OeCPoeMTPAlzgDjEbdw7G7jlfO/sypRC6+hqEOdnv0/KfA0hTQ+wvkWy2RT7
	 NeDeb/EjG78U7AuhgHKwofuKmra/0pBWKKMTSplqgNt0o4/yTBsokCQi2crrMDF5yC
	 TBWUD43+zml2fjARSTJmubirx31u+a5mte2rIuxE=
X-QQ-mid: zesmtpsz1t1796780960t43178562
X-QQ-Originating-IP: kw2VlWoH8RPuUptc/qFPiMYB0k66dL10k9vFShJ2EvU=
Received: from PECI3347 ( [113.57.152.160])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 09 Dec 2026 09:49:14 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 17596036031563781263
EX-QQ-RecipientCnt: 8
From: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
To: Alex Shi <alexs@kernel.org>,
	Yanteng Si <si.yanteng@linux.dev>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Dongliang Mu <dzm91@hust.edu.cn>,
	Weijie Yuan <wy@wyuan.org>,
	linux-doc@vger.kernel.org,
	linux-mm@kvack.org,
	Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
Subject: [PATCH v2] zh_CN/mm: fix a typo in memory-model.rst
Date: Wed,  9 Dec 2026 09:49:12 +0800
Message-ID: <78B5A9319679B446+20261209014913.1253574-1-zhaozhengzhuo@uniontech.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpsz:uniontech.com:qybglogicsvrgz:qybglogicsvrgz5b-2
X-QQ-XMAILINFO: MILDwNfFwYfBX/okIgyIr4TpgAQ7OYlSw/wdoUfBvMJIPNke4FXT5a6g
	TJM5MCIfE80wdzOkKXc1DPMMSFAabFcY5EiiIuR2pV1sSN7BPZ+pBNfi4zr0tCWybFnrgMT
	OEyLbeNvYmVojCaZ7Ml2WhWkkZY9cW7KRjP0izVYruZZKNHWEhm9U5UxxtdW6wUc/8BJKxc
	7XpudAVPvabbf7mTeJndNyPqNNn6jBRNooB1R04tP8gEew9Y+FXl7Zlk9hiywa069rY+IQR
	M3fzJYJj7zyfzTyJbXWX2JBxuTJEBqcvGaOtp2HFF2b14TYP/wPUORciNP6Qq6CVxUJ2OnM
	aLmRZ6X2HB7mi6j4NS7xKf2ry3wAfB6yhl+le4BxSnkt0jagkjeDkZutkYH/2uzaLL1nvmw
	alCu7cM8orhYxYTS37djMxvkK4AV/krObVmolxcxNRu6ahU7UAYl8Rvl3okCDPBEAfCJHJN
	j05ufaKiP47owYA9M3mbxlnAXO5C9qjzHy01so85+VGwRhQ7s4LL0nWJBgpg7hSPCqPTSLO
	O9vqi672wLjRHPlDf7O2nzfvenxQWhnoIsL7KSCYsIZ3EhGOWR09pdOwPC/MicaiK4LkawK
	u4nVum61u+GMeOpMz1cf4pycCohBVeQnsEPePAzRj0UYFIQ42Sm3Tvo2ZOWq6lIvYDnakj4
	ngZnB8BGUoIrsJpwiT/U0XgpuvjkFWaDcRoBH2isHv4JkH8b2WI4WkdTJA9QrlqhkwFopwd
	esDC4shw5GEwqncZSkXxfMrMDV7qYbRlqCUBSO/CIPts+UmggjxBb+ZFv6/4dBhrpDMkn6X
	ta3atq2zm8ne533JybmygF0xVFJBc1FkjDG9SVsJHbgfkxKwOnjvSCIFZRdGPfTC5UXw4ff
	23/djM0ZNQK+hmYablzhnZP0723OGbOOstXNDPVpB9TiiUjqZUkAoDpSENn1WCBiRdm2Xv5
	WFLXTByM5Wgy2Q7Xs7EJ68lkbqabuPJww5jSCX9vQSrTypoCpCFE+vdV4r/M5EC/nsz6F8g
	SllcG33MKIdA94GZkIS7b6mppNuJ4LxgCUNn7nudHvhtr22m2y
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
X-QQ-RECHKSPAM: 0
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: peejpkffugfciuw8bxzix88xkibksm81
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: E146D40007
X-HE-Tag: 1796781026-676951
X-HE-Meta: U2FsdGVkX1+Ko6X5hLh99WrUI8wez8DCDeUoK9aP794AsKwcVzrYN624ajYXS44G4dkOSQvNinvLs/3k2qkJAO6kUKA3Etame8dPCckWNP59NF4wJvzj2QM2QfG3Jo/BymI1DM6Kk9sByONlhDh0m+09Dy2msI8kGNfl+gM+1ztb7w98DXrdXcOH79toy1ZSxcJt+2NA38R5sTLdivlD1KeJrP73cWZgc3rLPhDA7gyixQjVYN3oFOH7Yf1mL9igViIcNfIwE3gq6OTynpsu7teGoqG96XGXAEL/nc7bPIs+L+72Ck3wcgXE8Sr66mgkimNmjvBljlWWo+vF0lhuFVSNBmPE+xp1qPKi3s0gxc3OSdo6OHzx95YS8x3Iggo+Ofdfn3YygPFZ6IvKVmwc7ukzNXwYSo1BMEwcpeMnt1N4zVwq5TlLExKWAahSDgCx9bk8J7y2ZMW4SpJGggYeA8kXQm06STcTVQtvbV/0RLX+PHOWHa//T7tMc9lRdeK2sgN8KUvh4mBE33OdeNey2eU6XwOMIQXy6uFso/19iyCqOrFGo1Aq4iw5kZd/ezouEX/zwTOrhNCZUPsE0ZJlR51AAebzbJlqq0xT2dK9GO8AijK6CxCGSFWrT7pM3WjiNd2xJaXR6ovvaWuOZCvW0K7Rk+zebm4rfGD1jc/bea3cnBfDd1WG+/V6BMLmwBQvIe0iLIG9OAdojp1BoTDhmZNio4sMfM1khca9cJ9fqXsX247QguqJFxh/hEB/iP2YAuC+/ESDC25G5yeIfGNcVNvZ9d81ugoC7F47lTSNLVqVgnApo+Ja+MykNTVW79xCYDhehT4JAKHJM/kNEk7B24BOof6Q14AlYE1tE2HBAcwnELhopHEcQFcjeJE0qTHTW5cajiJI4fe9QIGGQ9kE8r9d9aVHhTa5YRTOonJ0GsbHCC69XO07QEnydEsfyLxlqdsnLvzsQcB6EneiY40
 Zg5KEwJr
 yYrbHExYdC3h6WTqbhX1VAIiz+55eqPzF97vIPEFCDuoeVRK08k+atpzl80NzNH2kMF3GaSqhO55SZlUFRmPgG2C/wAJ6kCj3kCcteDNW/nPal6h8fTVV3fOMWFR9Tb0Fm4tBlwKANWTIDEi+vJ9m2+QY0oS/hW+CsBzLsy5ATI9DNIDGVKq3OFdBbU5EXdJIj8ZdKx9fIDwnpNxjYUSCsMPT1bVvI42xcQiafxFQRbhNHRzL2083YAnTn+gbkirEQ9nzP3K1Npbgh3fbZfEs4wC/xvyiuGjaota7DX46B8vmDvfOO0r5YxYuRz/g+nAbDbXRMr5B/LB9t3MESCG0Xf75MFXFa3Bu6f/9NXkKmq3TjmlqQdWgTWprFBl7wD8/VNOed/fWfRzd0UsaNnO2fV+rZZA5kc4qr1n0oGe/mLtHCL5e217EhysUC6lx9N3f2fmvh6uRSyIikFkCQeX49cyjwvBueDDxUlAfi8R6lMqkSPHvExSBOUbRKeTfrzdhqPlOEpLqYWRZGOTx6wUb5y1c1ymqieEp3eOtdeF9IPae3IIeuRFvzKksXELTW7Gn4jSn0GQQYp7iZEuNEEJQwKyODzXluibZT+mRutb9ufvaIoCOaACtvlbH4F20IRUv1QKFoQPZK2hH96MQiJ+YJixrww==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The config symbol is CONFIG_SPARSEMEM_EXTREME.  The translation is
missing "EM" from "SPARSEMEM", so it refers to a nonexistent symbol,
while the same paragraph already uses the correct spelling below.

Signed-off-by: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
---
Changes in v2:
- Use the full name in From:/Signed-off-by: (Zhao Zhengzhuo).
- Shorten the subject as suggested.

 Documentation/translations/zh_CN/mm/memory-model.rst | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/translations/zh_CN/mm/memory-model.rst b/Documentation/translations/zh_CN/mm/memory-model.rst
index c0c5d8ecd880..2f3627bc3dca 100644
--- a/Documentation/translations/zh_CN/mm/memory-model.rst
+++ b/Documentation/translations/zh_CN/mm/memory-model.rst
@@ -75,7 +75,7 @@ SPARSEMEM模型将物理内存显示为一个部分的集合。一个区段用me
    NR\_MEM\_SECTIONS = 2 ^ {(MAX\_PHYSMEM\_BITS - SECTION\_SIZE\_BITS)}
 
 `mem_section` 对象被安排在一个叫做 `mem_sections` 的二维数组中。这个数组的
-大小和位置取决于 `CONFIG_SPARSEM_EXTREME` 和可能的最大段数:
+大小和位置取决于 `CONFIG_SPARSEMEM_EXTREME` 和可能的最大段数:
 
 * 当 `CONFIG_SPARSEMEM_EXTREME` 被禁用时， `mem_sections` 数组是静态的，有
   `NR_MEM_SECTIONS` 行。每一行持有一个 `mem_section` 对象。
-- 
2.50.1


