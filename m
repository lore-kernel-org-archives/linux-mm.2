Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 78E7C606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 12:52:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i31PD48B
Received: by kanga.kvack.org (Postfix)
	id 6F1696B05B2; Sun, 29 Nov 2026 07:52:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6A2726B05B3; Sun, 29 Nov 2026 07:52:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5917A6B05B4; Sun, 29 Nov 2026 07:52:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id DF7F46B05B2
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 07:52:27 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 08C9040801
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 12:52:27 +0000 (UTC)
X-FDA: 85488145134.17.739D74D
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by imf19.hostedemail.com (Postfix) with ESMTP id 51E8D1A000D
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 12:52:25 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=i31PD48B;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf19.hostedemail.com: domain of 3ByAMawwKCNYR96FO6FDA2F88GG8D6.4GEDAFMP-EECN24C.GJ8@flex--zhenwenliang.bounces.google.com designates 209.85.216.69 as permitted sender) smtp.mailfrom=3ByAMawwKCNYR96FO6FDA2F88GG8D6.4GEDAFMP-EECN24C.GJ8@flex--zhenwenliang.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795956745;
	b=oitabFsZeuAPsfhCOG5GJIcM3JlZ0HjH6IhXW1vOWk6j+vcnK7ZMkrq04f4lqFufdbtti1
	1J2jsWWCS9cNv5lkF3kZmaLYd0A87QV6TMqyOZmxcoLwHKj8MTG5dvdOJtQL+00ehEbCmM
	PYHOiH2DnGEXZIvVFG6XMCXBQ6mXKhE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795956745;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=j56MLteMnWjCiFHq+j9BTJ7p/cc8YPWuezbr4qeaiNo=;
	b=fTskTXnrfior2u4b5083LHlxFtaHn9Ar4vqPva7Qywv5w7+eiSLhW2PRj4N5nU800xuRjQ
	x3cQT6omfFHFBoIgI2SHu54bYwFjkGcegECqTzBgFPaGBVBY/1TAtcKYGKZvnJ4hfa6fI4
	3hLZ0xJQ6vMZkuALWH2r3MDhOv+yYHM=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=i31PD48B;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf19.hostedemail.com: domain of 3ByAMawwKCNYR96FO6FDA2F88GG8D6.4GEDAFMP-EECN24C.GJ8@flex--zhenwenliang.bounces.google.com designates 209.85.216.69 as permitted sender) smtp.mailfrom=3ByAMawwKCNYR96FO6FDA2F88GG8D6.4GEDAFMP-EECN24C.GJ8@flex--zhenwenliang.bounces.google.com
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b40e7f4fa2so12113739a91.2
        for <linux-mm@kvack.org>; Sun, 29 Nov 2026 04:52:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1795956744; x=1796561544; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j56MLteMnWjCiFHq+j9BTJ7p/cc8YPWuezbr4qeaiNo=;
        b=i31PD48BRJnXZ1H0fg6dssh70fr3r4ZM8Nfk/Ak7AJNH2akosvYHMaGTlhQav4s+In
         PkEF/ye17y7peyt9bi6xF102wUKdldKXmM93yzihtHZg9RTms0C3/YfQnltrqRN0g9MJ
         uNL6xxrBaIm38x1Owc8xZ3JwNfgDM0HgY8JutNvw/oypbU0pHSNLA2nlBah1VZlke3+8
         ODAZBtZ7pDteopWpuyJPmRQryEaBgqXYT0O/kRx/YKt68AFpDJKZ0lfZFkKME48Z65St
         /ks9JG4FFCNF8Xp/ebcC4q2jZiKnBpWCj55l6/sJ1k4FBhjdUtJeQ9NIgL5IzVn0/rny
         O1Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795956744; x=1796561544;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j56MLteMnWjCiFHq+j9BTJ7p/cc8YPWuezbr4qeaiNo=;
        b=YeVCSfJ1e8TXp1EWLt8tgDhXwL3Vn5KSwv2fWPGyJuY8AhSWVDNMkaMhuovpRKJhjv
         Dsx3ePgCeypDt+49xMZCgD1oFg3iULLXlEBunRT0rgF4iV54fnk/xm/A4esXTFcSm7Yh
         XjNZxXXMFGPDNZIyTmafCQSL0aQmI6fB1ItRwjAdBj7v6F9+WjX6LTI+WPjLSTWACncg
         ROupH78u7TQf5XHqVV+5mdmEHGgdIoA4Vai4E+E8meCl4vrx0hhsv8y81wssUNJXFnEz
         uf5KwR4KNCWwB0aBiIsBCaHWVjLVgkBALw/fio9xc/sarZoDkgNnQDw1VpXSxcBiUn19
         VEHg==
X-Forwarded-Encrypted: i=1; AL+hErHu5HcI8Hh667FaVtfCRNvXeEtYnX+e5TqFVcdsS09xatBK5g1A873iktjqwqJAl69VRCY+T7is8w==@kvack.org
X-Gm-Message-State: APuU4Z9tsFs0M2EADoT7HdZFraFxSUNuIafGSeUKByc/mhH/qcIs6Axb
	BWSKzdxKpyrVoqo1eWOWkSflKivPTyzEKOn22/0xFjkWhbWccU3/KH7Wnkxg3kF07cScZ21aCbq
	Ltzcs1l38jivMFBU8UCp5HdqINtyrBg==
X-Received: from pjkk11.prod.google.com ([2002:a17:90b:57eb:b0:3ac:75d5:7398])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:1802:b0:3b4:e19:e127 with SMTP id 98e67ed59e1d1-3b41cb5009emr29397225a91.63.1795956743638;
 Sun, 29 Nov 2026 04:52:23 -0800 (PST)
Date: Sun, 29 Nov 2026 12:52:23 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261129125223.1182465-1-zhenwenliang@google.com>
Subject: [PATCH v2] mm/huge_memory: order the MMF_HUGE_ZERO_FOLIO test before
 the huge_zero_folio load
From: Zhenwen Liang <zhenwenliang@google.com>
To: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
	Andrew Morton <akpm@linux-foundation.org>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, linux-mm@kvack.org, 
	Lorenzo Stoakes <ljs@kernel.org>
Content-Type: text/plain; charset="UTF-8"
X-Rspam-User:
X-Stat-Signature: dt5g4qcbtuyqgzdwzg5k9fykc4hebe9m
X-Rspamd-Queue-Id: 51E8D1A000D
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1795956745-25550
X-HE-Meta: U2FsdGVkX1+DAvxVe50vlN3aIZtTnymkrwb79sXql0ZpY1SYMjoerutRbHabUKmSjaTRIVyn6RNwOEcmZdWR4qJ35C0N5yAyTx+biRAhIJI/0R2J/zkRqj6GraAoJ7Q88dtEHd/rdzdoAIXWSM94XgOzRKk1+cV259Em++5fdcbE4WoJwtYz9co14Apfi5vQ7U3be8oN0MDb1zVC5lHlwHUv+Cn+k1B77VlPEF3QSRUSgomvUQunoR6QaxS48qM8FjES0bKPAFBTE/tfP8Dsl31X1rW92af1JF1LK6Q0bGJaPdO+qDonPLk1ylqaR9sVAdcfClNIQRPHUY6CRlStLe2N+e9L7NMP9h5JurBq8W4kr4xymAb+IlB/z4rwnnVe4T6H+mg3Fatm8fWoha5n7GE2xo1hbwA3rx2ciRgNJPw4LLh25NjLyHwAP+C0laoE6lgnmkY5IeL6CBYvMtK7/pREFr7ecEO+c6sZZ4Ha2iF5zVHQKaK8QtBZW4gLY5nDHEhjC/7OCKIHrIbCZF8leuuyntdVbW/5d6BFQRLu1T/01Ac0HZrxR88EshyLsK9UNwY6gAqPtBntDDPAb2r9r6EJVu8RMbRiipfLVUaXZ7bjQJTPRx70r8uDc4hxzM6lhcLQwW96IZBmqPNsql05l9a+vBoGxKT9ZbezqWHLGVDU8sTRhtPRZ9Sip9yyi/wLGpsqk4EBj+tkX0qDc3T7t335UM+3srX8GWc1HfqCzBpxc9qU3KOI5gItrpcFbpp3LgPmqdbxLMl/fY72RsyrNgNCDI4/T6IgN5TNtpIOcASi3YwJypa241YRzWJ7KkycJva5O92FVYVER83z94DuVFuZ+yh21ru2qsofWrp89cdJfgLFpepNyx3riyZnxV9xfhIaVLw3+7zxijAnAaDFH3zwFXsVXstQzT5s3UsJ9t29juKGgjAVedLcgAsQC8Omn1x0Xu7AInq6Z/D+K62
 JUwCeBwk
 90cJqhe7M4hOseENT+HSZLHECaXfgdfTLvQV/+mIwC6HVw6EaM9vDfDBwsevH6tc9vqMivBJky+5uUx6zqAJB9BwlcNlzC1t5sQIKBiuDlCvqBqsK9io3kVEMGR3rMyvV3UlfOtSR3ZHvIu6grr7EyA2Z5EIYhZaAv8eLEzFEj0YRwcP4VtS7HdJV014cP/ynVquHxOOu1KG7geFEBYE01ZYpXooypDjh9j//VHCRhbBdxRMy9/qwMxgPz1ZPEb6KGtxFpTMX6oIlycaqz0ku6Pxff4vpIoSAJRbJpLznT7dxVFt3Yd2PU9pgZeI4zyoi+I5qGFOKhevNLFfCvtAaWDeKBRYUmLxJzYmGWDmLf5Jt1FVfvGM6atf5twF9GxNFcBTu+TpS3vJ5pt74+Tu7dRxYZiGehOkO8C0+cFhk4bYcJmTphiNzGYl0kOpom1B6sXbo26uMBszNv0bfcE6DxHDSQ8ydegsOQ5co0az8/sAPB+lOrc9Bxg41YYWec44W4krDtkP1pzVxxj7vg/INAOfe7hrmYmi3Fh/bCjVeFaEQmZPEAqs8xS7JQwqcNo5qQ6hfo0woPIhtcSHGl8XrxAu/eHnlkTRa7WbTRD9ArYK4lsfUKdR1Sltr32EYqZ0XLaB4TQ7+svRY4kVtJL6G9zXvn6h/Un1tHWqyQA92w1RsG8vWJWO6VVmg7iz4ZGluGURVd78amieH6714013WA7QeqqH7mWbN9xKubl/kZR8JH47QIE3JRdrda4mWLmiml2J/LQejKk3IB48WtgybEdSDgBIZk5CarCs3Hd85HkhO0H/AxQfsVfxptmGlpt4dxpV5MpoHiCVd1PINvWSmQmHOOK95/9MKYyZH190t3HZZ9Ap730MMIfPa637pFwDnJEHA
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With CONFIG_PERSISTENT_HUGE_ZERO_FOLIO=n, mm_get_huge_zero_folio() tests
MMF_HUGE_ZERO_FOLIO with a plain test_bit() and then loads
huge_zero_folio, ordered only by a control dependency. A reader can see
the flag set by another thread of the same mm and still load NULL; the
fault then falls back to a normal page. Add smp_rmb(), paired with the
full barrier of mm_flags_test_and_set().

The problem was found, and this patch prepared, with the help of a
formal analysis tool we are developing that uses AI assistance; I have
reviewed the analysis and the patch.

Fixes: 6fcb52a56ff6 ("thp: reduce usage of huge zero page's atomic counter")
Cc: Lorenzo Stoakes <ljs@kernel.org>
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
---
v2: Shorten the changelog (David Hildenbrand). No code change.
v1: https://lore.kernel.org/r/20261129024728.282267-1-zhenwenliang@google.com/

 mm/huge_memory.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 75e8641bf9ff..c31fc1c7d01e 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -395,8 +395,11 @@ static void __init huge_zero_shrinker_exit(void)
 
 struct folio *mm_get_huge_zero_folio(struct mm_struct *mm)
 {
-	if (mm_flags_test(MMF_HUGE_ZERO_FOLIO, mm))
+	if (mm_flags_test(MMF_HUGE_ZERO_FOLIO, mm)) {
+		/* Paired with the full barrier of mm_flags_test_and_set(). */
+		smp_rmb();
 		return READ_ONCE(huge_zero_folio);
+	}
 
 	if (!get_huge_zero_folio())
 		return NULL;
-- 
2.56.1.839.g22a8290db9-goog


