Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AE261606A31F
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 23:32:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QHQho7nF
Received: by kanga.kvack.org (Postfix)
	id 6BE576B05D0; Mon, 14 Dec 2026 18:32:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 69D486B05D2; Mon, 14 Dec 2026 18:32:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5ABC06B05D2; Mon, 14 Dec 2026 18:32:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 39FB96B05D0
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:32:13 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id C1C1C1C42A3
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 23:32:12 +0000 (UTC)
X-FDA: 85544189304.18.BA07E5A
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	by imf28.hostedemail.com (Postfix) with ESMTP id 15CBFC0019
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 23:32:10 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=QHQho7nF;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf28.hostedemail.com: domain of 3eXwgawYKCFQwHw2492AA270.yA8749GJ-886Hwy6.AD2@flex--avagin.bounces.google.com designates 209.85.161.71 as permitted sender) smtp.mailfrom=3eXwgawYKCFQwHw2492AA270.yA8749GJ-886Hwy6.AD2@flex--avagin.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797291131;
	b=hP3uSv0x6UAo/ud3GLIFbOL7STQVO/MbkfgrUruufIeT6I0GgqxDxcqfDY5FuxoRyS3MJA
	6sVV4xl6TemA2KacclvfqtT1KZ7zcgQiOIRcq3ByvL09ehDL/uIpGbR6oNd3cPlo31yIOR
	qGaG5NEMPEhwdWbp2bfuZcJnhJsutF4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797291131;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=I/Pi1HWdMU0esAcclI54i3UYjuC/ZDbL+DnqafG2Lyk=;
	b=v842Tsl+GK2DzDsizIb71+ZSFue2RkAv2sgV9/c0tw3gU8uFW933XoLf0SqGBhpm3CTSej
	9mnGtxDmxqg/EPgeFH0Tm9/uVs/XpA4COnte/pl8AOH9Cw5Lea/QxPpdbx/eAZElMmerZ0
	aFjMpwbaYQ26lTd3mdh9n7ulPBtUuTA=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=QHQho7nF;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf28.hostedemail.com: domain of 3eXwgawYKCFQwHw2492AA270.yA8749GJ-886Hwy6.AD2@flex--avagin.bounces.google.com designates 209.85.161.71 as permitted sender) smtp.mailfrom=3eXwgawYKCFQwHw2492AA270.yA8749GJ-886Hwy6.AD2@flex--avagin.bounces.google.com
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-7170f8d912aso257583eaf.3
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:32:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291130; x=1797895930; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I/Pi1HWdMU0esAcclI54i3UYjuC/ZDbL+DnqafG2Lyk=;
        b=QHQho7nFW3ZN58Mp+CtDwta/T7zQAdL/tZB7owewpe4rgtYkjkPnZEPTuUIAuB9kAe
         NCj8Rr7LbhfP64v3ru1CzXfarJMH+e4QZBtatjIVpEon3Q5mjKMnDQ0vBn7OP1/6C0cT
         kdf4gBWNVBBZht37HboZuFTyZHa+TL9HchjYk4eOamdGrmzD5fw70JXX0puPGTUmeVHs
         f/un59uPiUlZzVhcMtkBIZ/imERA5PsNMcoSV7/jLKL76GrKUfjJpmXshwA+f387wb24
         e95WsSOJbkuZ6yFN2ysbWwXrsBOtsLk0qnfacsHupY/ohfTlnc4NCE8sQQEHkq1p0SwX
         uujw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291130; x=1797895930;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I/Pi1HWdMU0esAcclI54i3UYjuC/ZDbL+DnqafG2Lyk=;
        b=i1KrmPp+VSKVtKLMUSdIMRxRCNuv5bSyBvrbXEtAx24zPy75ZuefrQAR05XTjwDpk1
         UNMiaB1wctxbq+JagksrrFFsgOvQf7GkX/FMLT2eu/Z3OhSreGa2t6DOD/R9DB8EaRhM
         5gq8GFa5oEzDPaAVFfYWCSANvjpXghuPWdwSbKxmJUuDdqe7U/jXM+7I87jgtEVKIPek
         fgxM6JZgmKUhmnvU1yFQMnIvDpHdfAYcr8XS/vbfNWjPkZyZoTbN8JhJutVMNr/2kSyL
         UGtzm6F90JixzZb3t8l+jLbHBlEKiS6pGXQO0/ueTEa4sbkEMHk8ISFaNwR3jMbteNKH
         EVyA==
X-Forwarded-Encrypted: i=1; AL+hErEvlNYdNbTSqN/3/cOjQgEEfbK9l3kMtrDcJYWq9bToFk8E0eaDdJ+DbmHXKYDt3INScb8bPjTkLA==@kvack.org
X-Gm-Message-State: APuU4Z/IGsFapCwNPmRwXcW4NiVxISWrAILsu25NeKmh8M+YhYH5UamY
	ZKq8YOYvvsoMLfmxx9uRtcoJ6xP9tJkvzOtjpeHczRrzJYHVKRxWP6wuQYAn6QTx5QgsPOcFMbR
	dc9G+Ww==
X-Received: from jabcf18.prod.google.com ([2002:a05:6638:15d2:b0:622:c8fe:5dad])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:2918:b0:71c:4c8c:ef0b
 with SMTP id 006d021491bc7-71c621cd7c5mr7589433eaf.1.1797291129985; Mon, 14
 Dec 2026 15:32:09 -0800 (PST)
Date: Mon, 14 Dec 2026 23:31:58 +0000
In-Reply-To: <20261214233158.1683994-1-avagin@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261214233158.1683994-1-avagin@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214233158.1683994-4-avagin@google.com>
Subject: [PATCH 3/3] selftests/mm: disable THP in madv_populate test_softdirty()
From: Andrei Vagin <avagin@google.com>
To: Shuah Khan <shuah@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>
Cc: linux-kernel@vger.kernel.org, Andrei Vagin <avagin@google.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Lance Yang <lance.yang@linux.dev>, linux-mm@kvack.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 7yoqh8zgg6yoyrnhfntitiq433a37qjz
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 15CBFC0019
X-HE-Tag: 1797291130-522311
X-HE-Meta: U2FsdGVkX1/4BbYu2ocjbmyXIlQf+03rPfuu1yzXvYq+zEct/VEvGYbOwXG5xn5WXz7gnvwrmmlcdOPglcAz+U4Blqmxz0cR6lSZj+Y4BaC1vXGWiivQal7Iemn2gXNx5twC/o7i+iDCyVaE4MNFNQTgvx+SaZc89RyGu2UBkLqV08vkOawbIa8wBkZixdRc9Je9MbvMT27BFGeYmzH6pb+jOAJ9PZ9yRYLfBOA2ORqReG0DsqFhL+/8sRpziH2qIUnAt9XLhUukeoY5lJMt1WsYBfQ0qHCDoHrPGAhbzFCYAUkHBgsDFfhYBQx75AOIPNVzQNXbRyvveF1EFDs+XQPxUKi7W84W1QZQYDK0+s7V19SVof4LunVHUNv8SaZApk5q7Ads8t1gCsd84u5Vg3C7DM5O3e7xrBSmsdNdjiCyhB0zixVsEnRR6Y7VAgeQpE6+qXO5NNtP6vYREOTybVUbAIIIKzySvBOZkhg/BphN65UkK+hruLxMUyMtKpFXOHXQ0LtOb5E0uUPpLuap6y243JrrbfcWFx6h90CfdQdxWb+VuQLaY94QTe+QaDBvxTEcTUSVBOB0MZJi/mgQPi4OxfLxLZN556zBPqgCa0Ysu5Eo3bRhbPhFi4wOEoeZjWNRWX1OkY7RQpom9XI8cwfPjsII1bgwtYg0N/SVxDr5St3vfZGHok1Y91SeJlsh+THTB6NmUstqNahRyJioleyiMg/GfzfsyLST9Q+Ig0jymUd308n72Ap/mPiwXe9+b/eAwEe8duLDOTKQyRwGRCUeOSexDEs9Wg1wrxS162ahOCa30LRYOMmQ40eKqA6MbeyN/8By/O0TMh4Mwk0wpcTFzafyGVJUL1iIrcKPYPRZS+XfKeGQE5qVJS/GSHuX4L5DgQKqqBlKCY7+NBc1eRicx9AzZwVN2MhVChPulQucR2v+YgyoB3tDEwWEkR40cdibet0z4sYgIh8O4yS
 pMphOIax
 7Rn6QFbCqDr8yY3/vy39GvQu5v8v5bHbhFo6DxpdZ+2JPUGhnYYF6KZh9UTGbBjy5i8PjTPlM2YJ0R3g1IrpBL82+X1o141R3xlXM+SRfkWbnZ49TzFeKYitMbAZEec1Me310hPww5FkkP8mBZx8+5VBR3EwRSW4DzsjR3iDE+BfqA3f4cWWdwmQ/Rtw6yhQPKzpmyd1iuvH6PoYTSskvw3uWJcjRQxKEa3l2ruLo/d4+BDNg8byEEFsVj31oRBIFWc5q69fHnCqxfhBob/c6rNBdGu7dOP6iu98Z9KNK+2JMkXDl38D3OeORekKrbnfC9zyusxwPO59zJ7CNBtuVzDZWkLfTRITM7JaohsvWRQ0XYmvxyqvNDyNBkEtykNsE8zaGOsl4MLq3/pRZR3ViQ1ic+DRxaBe4p5nnyhHBma3CR++N+VcES45EpwrzqQnDyXtLbr+pT+j01WttJzJhbS1K/1hfYpb7uoz00YnCxdfrbPwrHFKd5L3jiN4ktFsBPrQXdCAwCkNe2yKdRcfeDSz3jCqVnRwg29w73L9mLDZE/Kpr079JPApqs5Q84JbmSEBmNJppAuo5due2Y5DxeeuK8Eoix8E15nDdgW+J5GW3P9btbiDF13Zj1WFsB1lEpwzGs5J9eS1SyIlm3b0mfwKoCEPKTumiffX5NLV0ZZvBZ3q759WBG1J9abup5rjtj81mH0X+wEPfPnxUXAv1SEZGR221TNPMZuC0xx3T7m5ZqFWBy0WjLZnSgSwmbym6Rb43lnPu4Ksa8EaCkq8NlYRgwP7u2fDDruVE5Nq8hQeBxGwDounwuqlK/g==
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


