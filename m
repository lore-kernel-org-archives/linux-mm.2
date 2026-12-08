Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4F231606A33F
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 23:43:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Npb2NI3o
Received: by kanga.kvack.org (Postfix)
	id 2F1E46B05B1; Tue,  8 Dec 2026 18:43:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2A1B36B05B2; Tue,  8 Dec 2026 18:43:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1B8056B05B3; Tue,  8 Dec 2026 18:43:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 75E286B05B1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 18:43:35 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id C9461A784C
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 23:43:34 +0000 (UTC)
X-FDA: 85522445148.29.E3B0588
Received: from mail-oa1-f70.google.com (mail-oa1-f70.google.com [209.85.160.70])
	by imf05.hostedemail.com (Postfix) with ESMTP id 1E8BA10000C
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 23:43:32 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Npb2NI3o;
	spf=pass (imf05.hostedemail.com: domain of 3I5YYawYKCBIsDsy05y66y3w.u64305CF-442Dsu2.69y@flex--avagin.bounces.google.com designates 209.85.160.70 as permitted sender) smtp.mailfrom=3I5YYawYKCBIsDsy05y66y3w.u64305CF-442Dsu2.69y@flex--avagin.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796773413;
	b=lnZsc5VcD8sGGB2KUWeeWv84dwJDMUZs++y9GY0EbdlspuKH+GHX6HwyL8Q+MDXsdgrsOT
	qdZBIPNHNGBhCJu0NNLC9fUxflJ5wxFXyhlRz0SFAOJpLegg2CWkrSFBmlcAouHMKL1AHD
	IVx5YV8UhKYxHohyPrW/KjNfnvPfgd4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796773413;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=I/Pi1HWdMU0esAcclI54i3UYjuC/ZDbL+DnqafG2Lyk=;
	b=C0jF82yBRhewhhnX1Lxy5V7ChHK9fesXWuKhwq0F4Bk82WwUwfY891Bcfua0VdU4uPOrvx
	StHwmajWKWGh6oSOcLuopqm72K35DJHl9hdtrHs0WqX//FMuKVSCP5HUuLtjmBZb2O9AGq
	XxXaoXquy7luqOtRUhUfSvVwGfHH59I=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Npb2NI3o;
	spf=pass (imf05.hostedemail.com: domain of 3I5YYawYKCBIsDsy05y66y3w.u64305CF-442Dsu2.69y@flex--avagin.bounces.google.com designates 209.85.160.70 as permitted sender) smtp.mailfrom=3I5YYawYKCBIsDsy05y66y3w.u64305CF-442Dsu2.69y@flex--avagin.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-oa1-f70.google.com with SMTP id 586e51a60fabf-49e379ab077so275383fac.3
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 15:43:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796773412; x=1797378212; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I/Pi1HWdMU0esAcclI54i3UYjuC/ZDbL+DnqafG2Lyk=;
        b=Npb2NI3oQhbJL9txuHubsIA4G0rUF6bzIH0IWgDPhynQ/cxu9FwmRkQg061hG6Cwgw
         Bnp9WHxXjQ7L1Hw3vcsaxc/mCAgHVzRndGtel5jp8RuNDjWFiOzPo2FLHiUEewTtoS36
         /7y6qxxQKYHNlBW3BRviB9Y6IuHWPOdRHQjQmWbpNWgNvPLsQKTem1MLqLI/rpW7qjZu
         lpP4PWzlboPM7KUx1xicGIaA5TdCtyQ/Iwakg6E4Jf8OD43avRn/hYDK3YBoiFgSntKk
         QN88geqMCDti+Wu1yJL2JqCOiq+aKfATl8gkjNn2fHL1QpFArKDMbAKaNLE+Ey0VLWTy
         XYvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796773412; x=1797378212;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I/Pi1HWdMU0esAcclI54i3UYjuC/ZDbL+DnqafG2Lyk=;
        b=NPaLGZHhFs23BI2kpERgA+a+NvDApCyoChMpYzyys9P1Z4L+lK1dq2cZtt+nijr0tH
         t/NJH5lkK676tSMMiM8UeYwNxd8Gy/eS6MZfW/w0oe0KeWcHHdNif+QzthVQ16u32bQO
         ovVnz2nm5kfg2T4afMdxc/qc8ORyoECzeQPSz00Xw3FrAjaEgPg6hf7N3xbgPfZ6g34/
         oybAYPDX4le3sNK3Bo1C1ecCZONdVSkUl8p0P4r98+TNczOS5FMhM7I78oDx/HGTMuEg
         +hZEDwqwRcyY79MSpemjefbNtiHQvXaWkJiMtbnQrCSkEhaXVS2ns+YXNL9I9fvuKovB
         ryzw==
X-Forwarded-Encrypted: i=1; AL+hErHbd1qFRLRNU8lIxp9a0ILq/rQea25u+Rfiw4GIUjjzqoT/iZTOziXl1+fey2QRzoKDMrXqz0iUIA==@kvack.org
X-Gm-Message-State: APuU4Z8J0Ae0EmXvfsrdTD9YI59Mj8Ce/LRi3VsN6Gb7XCaGDBVjNozW
	Fu0oHQdjgKrHrZGwIOSqHx45KbxWR2L0JhHP9jCH/TI0NzlKaadyjrwUzvfhiDbykNkzFf9XfGI
	2L8WihA==
X-Received: from iocou8-n2.prod.google.com ([2002:a05:6602:c308:20b0:9e3:4b87:936d])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:c121:b0:577:2888:47b3
 with SMTP id 5614622812f47-57f93eff606mr638011b6e.44.1796773411979; Tue, 08
 Dec 2026 15:43:31 -0800 (PST)
Date: Tue,  8 Dec 2026 23:43:22 +0000
In-Reply-To: <20261208234322.886919-1-avagin@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261208234322.886919-1-avagin@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208234322.886919-4-avagin@google.com>
Subject: [PATCH 3/3] selftests/mm: disable THP in madv_populate test_softdirty()
From: Andrei Vagin <avagin@google.com>
To: Shuah Khan <shuah@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, Andrei Vagin <avagin@google.com>, 
	David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	linux-mm@kvack.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspam-User:
X-Rspamd-Queue-Id: 1E8BA10000C
X-Rspamd-Server: rspam03
X-Stat-Signature: fjdztqiukwgeqf997x8w5dktt9dghagr
X-Spam-Status: No, score=-27.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796773412-550554
X-HE-Meta: U2FsdGVkX1/khC2noIKKhGAUuC81Ls2GO2YTWC1ADXDl0Jre3GaT38IF/OdiZiY4eQXEFAUhEyoQhhXG2u7xeu64h3TGTuOeqhEC0ViIFxYfafkChmcowrfvPgkjTOjpDsEce43lnpC2OH2UN4EIL/ja+aFGqmLcYHtrAxHpDAMlSynZWFDzInaLRIriPp+iQKv+gfReveHmXj5uraYnNSdt1w8dYB2HOFGaKznH3rZchYDCU34KvVW+2H0tK5iknzZq3lDL2k13RII1mfbU2RKweLAJRUUKYQ0DPsVONlw5Xm0oODeUAfH2b1pib3M5ls1siWgFnHSuRUOMheFTcSjaoBHpe/QnAxKTiBlupaeFhaNm57a5vkSM1/9UkAURsHMab2QubYCKTnkr3EA+aAM5w1W3XxMuRvxlvPhc4TdVrMmrQ020CXw4GH58tTK366zdeWuF+jqkI8Op5XXa7xYi2A3TUoMF2LNWG/I4MPR8xYjANqJe4D0MsNMVBISpBQhsXD6PMg30nd2u+vJNw3Ql6cF/5hD6beFZigsFln9/P5StMtI4irAVkbR5z35zvC87St5/YkohzciG+/aH5bDz12W7R3zyMSL5waxLwR0PJ6FmaRafXuyntz2CS28pWh8880ZUOmmqsEldCZYy3GkTp2IqwRmGaVT9O3zMNK1aJJYItguviiid7zwKeU/Zlnd9FF+HeEY9g1Yf2tqj8xBR2CfwjSkUFZsdba8OBTNJf/w6xr5KFwoIwqcQCg3/hLU95HO8OH7j2ODFNhPMB/Je6lXt24aMJW0oT5zf4kiGd4yPKKUfGfz/88PT3TjzMxT11yONV4cYxbmBD3dvVn5KIxjtj7sD+R8NjvXG18onGSjXXZnyOdI8lI0qkriikMs3r0caKe3nWd1kXaT2zJ5FkpLfbsEWkP2RAa9dxr27nWsmdgRDEpGw7K5KhFf+K3nVHddh1tvpcTayRXl
 Xp1svPxF
 SAGLOqmSgdoYheNDBliIUllKu+Y1+SBB9+CcwBOoN3m0iVRmyVCakjOj6voPUbk9CTT8+iUPVXOmsWjTmIS49HXA60GwTYWasQRUOzROXg9Bh4N0Gnrqnov7usgN9xgrDVqTU8i9Q3OMzwSb5LqZvGfTxcft/4hHOI8NTK0Ys8NYzMo2h77UvBWv52aquHO0968M9eIKAFfGt/mZPSd0dlstafezhCEuJrVIXtcszjnxtd3KH73HMNmkSiWuzTMC/xWhWtpe2E/q52sSGkN8SXdBetBli5H4Z1hd1uvh15Nt5aZyWvBLTvanWERmoDjb/BmiUrVoMGy7+Pol7hMQbLPA2WyrksSlZMTZe5xD6IRnv+R3oR/1pgXQwTwx6992HS5adRyYj8E5J4UNdHfFPEjyzW033jrxGIa7d/A8K56Tq88k4aV+Kcv6e934uxwL6uRT7eK6kFefcVRwM6j2hDJg8gHmw3tLuUwEojv2WtLdzcpJWIZAmvB68qMOqtZdMPOjzq/SIcsX1B+3RePQQHoejRGGn0os82ivAPA8zV/GcnQU9U7wBQCAU41T+gONeM+6DtXXt14CPfqUd2aGPiTmj39RoInVwzLq540WMHo+H+PuTj9hsNMg3etWkujuyOc9nnTN0s/AtBH17WWn4qmFNhVoHVzt5AZ/IjlIyswFJV6May4C7TkipChIPB3xo82idDmLCJ7vv3Y/LKVTj367Mqz5A1+QMkOA0re/zG1A5530jew19k7HdgtvyZI3fhue4MXsXchFsokxPShqQL0zSQO3X8iCpQ2Qzuu5UO0rODndIbl6tzjmObQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

test_softdirty() expects a range to stay clean after MADV_POPULATE_READ.

With THP enabled and transparent_hugepage/use_zero_page set to 0, a read
fault on the range allocates a new PMD THP instead of mapping the huge
zero folio. The new PMD is mapped dirty, and on x86 pmd_mkdirty() also
sets the soft-dirty bit, so the test fails.

Disable THP for the test range with MADV_NOHUGEPAGE, so that
MADV_POPULATE_READ maps the shared zeropage.

Fixes: e5bfac53e310 ("selftests/vm: add test for MADV_POPULATE_(READ|WRITE)")
Signed-off-by: Andrei Vagin <avagin@google.com>
---
 tools/testing/selftests/mm/madv_populate.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/tools/testing/selftests/mm/madv_populate.c b/tools/testing/selftests/mm/madv_populate.c
index 7fce5d0b622b..84b374cab70f 100644
--- a/tools/testing/selftests/mm/madv_populate.c
+++ b/tools/testing/selftests/mm/madv_populate.c
@@ -244,6 +244,13 @@ static void test_softdirty(void)
 	if (addr == MAP_FAILED)
 		ksft_exit_fail_msg("mmap failed\n");
 
+	/*
+	 * Disable THP, so that MADV_POPULATE_READ maps the shared zeropage
+	 * rather than allocating a writable, soft-dirty PMD THP when
+	 * /sys/kernel/mm/transparent_hugepage/use_zero_page is 0.
+	 */
+	madvise(addr, SIZE, MADV_NOHUGEPAGE);
+
 	/* Clear any softdirty bits. */
 	clear_softdirty();
 	ksft_test_result(range_is_not_softdirty(addr, SIZE),
-- 
2.56.1.987.g2ec0ab4260-goog


