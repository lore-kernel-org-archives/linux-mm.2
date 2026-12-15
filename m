Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EA8B8606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 07:37:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rkq+Itpl
Received: by kanga.kvack.org (Postfix)
	id 4000B6B05B3; Tue, 15 Dec 2026 02:37:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3AF116B05B4; Tue, 15 Dec 2026 02:37:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 278BA6B05B5; Tue, 15 Dec 2026 02:37:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A60736B05B4
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:37:12 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id A7D8FA8EA7
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 07:37:10 +0000 (UTC)
X-FDA: 85545411420.13.EEDA7C5
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	by imf23.hostedemail.com (Postfix) with ESMTP id E5DF0140010
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 07:37:08 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=rkq+Itpl;
	spf=pass (imf23.hostedemail.com: domain of xavier.qyxia@gmail.com designates 209.85.214.172 as permitted sender) smtp.mailfrom=xavier.qyxia@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797320229;
	b=YuRNdYvPhVBpILxOIR5wnaeGBpxKOSe9kQ/TP72Bu/2UAeckGUW8aoZsDtPZZRHMXZGYOT
	vbo56VR1qBrAFmLrTLGxgI+FWdY6a8+bKUC+3JiZG5FJ81VX6dURHvVO7P2POPG9EVq4NU
	7Rj/aRDpJq69XpI3nAcZUqNRFXzGj4Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797320229;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=+FIO38tPUnTY1bMXWkt3wY1YhnGwNwg5VhRHBgoa6aY=;
	b=crymKO1cs0VEmmpYHbag7ndK7PiSTGHfOkSFW35Yy+tdZoLSmd5jL01K8likVYmH1X+ncP
	Z7noPERSjUjnxjLZ0ZZ2vEkP2z0d8MMbzqmw13WRXGozWPzY0A4j7gQ3x0mc1BZokTYX55
	wnjsdIqsGK5Yh2bxy52I9PXDTX7ig10=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=rkq+Itpl;
	spf=pass (imf23.hostedemail.com: domain of xavier.qyxia@gmail.com designates 209.85.214.172 as permitted sender) smtp.mailfrom=xavier.qyxia@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f04e3bf46dso3739055ad.2
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 23:37:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797320228; x=1797925028; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+FIO38tPUnTY1bMXWkt3wY1YhnGwNwg5VhRHBgoa6aY=;
        b=rkq+Itpl3P7czXLbRHOs82upIz7qEl2f/KG3JsceyBdjzqksytCCommpztR8UBsz9Y
         HuQpnwu2RrKYvwBcVrV+ClP9j/1wYi0yBL3sTzbdPaCSw8xGg3ssresrXl3tPhdzpMqc
         rp6rZYIdBUgnj4RZmZAtgyDxS37Ibbel+FJxYN5/hbs9349jaoHUxTiTmo7tz01ffzL0
         c8t2f5FiiVzg2w/dyFczKKfFAdw6RQ+kOxoE2lYx8LsZHQb6gjbC3vDjXqqz/SQllYZj
         IMXRaOyyw8RIfcfm5Z/zqD5gXZ4J0n+el9RR5U15rv1HuzzAWGfMJVeFUtRcvV9bwRQ1
         iIew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797320228; x=1797925028;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+FIO38tPUnTY1bMXWkt3wY1YhnGwNwg5VhRHBgoa6aY=;
        b=BNvFbDp+GGKjPzPkTeARilz22QItRr+baAwN0XtD3wmfSay2KYfWtsQe5GsjMGMYEr
         gEObo8WX+njL3rapAMPM/J33lQZLx1ZCAY7EnV9r0QPdpBHct91an0iCZXXkk7WW9u9u
         v/JkoMy0D615r+es5tdKLHHi3Tv/VQtBG+kuIVFzsiagL2J/QM7pO1dG5gxVTkDHBK1/
         cbRcZTWI39cPkxfWq594z+onvbBfCO3X1OWC7H/Uo4hZa8dlZno6Rp/ujSBQHdgVIrt7
         TrfFMbar6Yl79hNNw5HF9m9JpehmoIQQQLPEbUuVewQnVqX2sRN0FZofiggypLgsiZYz
         Syfw==
X-Forwarded-Encrypted: i=1; AL+hErEHziqqweydqja1NneOUVjEbukzSJYdDYvk94fQyLT7g1g2jQUo/s1mybi2KCIdi4fUV+1HLu2e+w==@kvack.org
X-Gm-Message-State: AB4q+uHQWk1ErlR3FzBjUUj+E43JDNQkUSO7gnLdHfJfTu+KPZh++Xio
	Vv7Il5Tz27mhc4AmCLOQsS7+DbW1JC3lsNb5kco/D/Ho4rTtCJTr/LT9yjVqUep/
X-Gm-Gg: AZFdTZeL8SgpcyOSe7bluOZ0kxUp8orlQ9NWnz/MgsyFJra2ZVLfh9vB2NLUEKzdXLX
	qG2whetrotR301RuXW4jDL0bVOmmZXdSQg9tdomCxj3ZWaUuHZzN5aFrSXn3WxAC8nAzcy2C8ks
	1IyiUK8sovogPO2EizkCG7C4jhxMR53u8nBWTAE6RSDseRPdtBhmySDvvUQU6J6yVxRtXUSqqNr
	ChWGeSXOYZKmts1neCfB/CbUJnWrTqRcgcpOSunw0iLZxqoEprfF2Y3vp3FX3buMPmg8FPY7YaD
	T2Xfibjm7x7tWK2R8B67uEYiHQIY+wjgIToUz2UHiF5AOLvJ+Q/K/tGaBJp8FF/OEMt4BQ/DsLt
	uLL532Pb13bb0mLAKFp+sM2PfQ/Elfsd2HbYy+20RRnSKasZKLagTyV2M1Qb1U8ZuKnkDDW2nz5
	K2XVT/5udIVql4wz+DLQqCNwi5uGEY3EeeinYqdjhBzRxDHefN94lWbakpNu0EDd5aeMF2kgXAi
	WXNRhkB3WCDkCFEwrsOJMSzABBCXaju2pOaykZbbkFXspxBQa3HLgDHNI6V8w7xuXHSJkbKHB50
	9nSjICxPwpBxWksqCb0XbGl9k/BFMWfw2Dy3jiTDhoSubNIw8QFsGJoj/5lzcR2irQ==
X-Received: by 2002:a17:902:fd85:b0:2f0:2a4b:8f82 with SMTP id d9443c01a7336-2f4a9516d5amr71068765ad.32.1797320227723;
        Mon, 14 Dec 2026 23:37:07 -0800 (PST)
Received: from szth-acg-baixin10897724.szth.baidu.com ([120.72.52.138])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9f049sm10782135ad.47.2026.12.14.23.37.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 23:37:07 -0800 (PST)
From: Xavier Xia <xavier.qyxia@gmail.com>
To: vbabka@kernel.org
Cc: hannes@cmpxchg.org,
	zhujun2@cmss.chinamobile.com,
	linux-mm@kvack.org
Subject: [PATCH] tools/mm: page_owner_sort: report input read errors
Date: Tue, 15 Dec 2026 15:34:03 +0800
Message-ID: <20261215073403.3376995-1-xavier.qyxia@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: refnap3d1jj3hcdqqyxsa9p9cndr434e
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: E5DF0140010
X-Rspamd-Server: rspam01
X-HE-Tag: 1797320228-464639
X-HE-Meta: U2FsdGVkX1/ABmWQeE9kurPkRCfSIf9XScZsbmO/cewtQT0fMRPtLtYxbMZkKD3Batw526C0rpg51DlI18GIffniltAA0RUepuuBCYNoya9jwhvOsY7clVqTX+X05DFkxFyyFyG1U9lTSnECsx42xn4GtzyTnlhl816EKqBmQTLH8qvwr65Upv9lq0gZgGbYgDgg9qm4tkRFhQrObxPKxW9ZghwuiQwJ+xyrwyRzwXnofeysYUqrlU4iriXxtT1gGGfb0mL3UJQn6um829TepMlbWztESmbOrTlFAMmeqdzvwvT4W1LG6Rco+FpOCRZOnOWVOOiTlG0/yVGhoFcZS20PT/zQmxkvCafN/ARL+qPPhExxYtEsvlamtmDMpz25vDj3VCg1rVWQhBA6OIP2lIo8z7BKaePwOm1/sHz35wjlMJmm5PiKWAZ7cvagjs4Se0fPpRQyqT1CJANvYr0HlVS5lcsAKQ+A6AYpPOoaMF9fqhnQwGFqu8N6tL8zUyVwso33Oqq0oKk2LzKxVmn0tbOiLsVSN0Ik89vpCmgq0zSrsQtaG93ebZ+llFbEpXmVk5wufpBKZPLYtgJeDVJD0pwzY/MjiO/4/CCm3KXZ3kho7mo/+mI01dPeji4qm/zpma56kVkUzv6a6cKuF5OffaxCa3kUjn5E6oUSi5TZEi6XZHv33m3stwEhUBzVzCsA1axFNtGpRTD2q6wU+kQxrnbH3x/rPs9uhJ78aUgPFr5WbpJmosV4aAor4BvDtPc4hgAh0w7t4aLOR+WcQC+IRceLIaZB2HFnKffV1uqAjOybcBOxmXDKeShzY0HRtl2XMTWvdoIVJjsB/F4I91sBY6Fe8KpPThmJCBD8um1gnApFSlNwLhI+FWticW7S2t4kHhUuDs2R5lj2vEhGv6QdQz+DShZgcFuqqP5MhJ3IClw1b3psShKYRgK7GGJUaPLOM1CfYP3IasndOdA+EB1
 sHtgWtaP
 lQ/waA6HKortsmIvZ6i6m4LJ5JSqsxVZ7EKAGkplcP4sjRxMsxSQA9glMxJv1R0PaOUKZqja0cBFZHz08PPcRXvf4hrFdB0uV3fIRJ4PX92KncBsU2v85U2FMHqcMS0SGak/Yb1xNvadsp/eGyyE+y7/WXfWvKjRUbe9601xfxWedwJINq7ODpwkCeCrwWeqiqvGQ5rR1u4pvl2VOX4D/DeX7SAtNuCwS0xrzsGILSV5/uXxLKBBki/oxWqkn4lTeEwFXaDffLIjS3hpoke6iX29cAZmoJlvuTHHYgTWcXz91oa7NIAXEtEaJqCOZplxH5vIVmCCKYN2PvUQVenr3imVjQYA7cxgsCpzqP71Z0niyCFQKYnQIB/+/lAwHa3agMn31gl4zsDsBWsHX60Gd3f/VGLS8bUldIafqaFgKtMJO829EiEKNCmzYG5cba/vY/B8PJhR+Ng/ZtN10y+ayPI8jO6eJklFOliPqSzN0wlmtegWWlKEJ25l1Piq9tcXQy7NE9GRF+j4e+BHjCVtH3jfsSez7HX+NfBbbl1nVkMsiYICiNFJb7/XbDAiazMTAEL7tLTeRkecBdhZfsKBeG8+PBiyd8DwAFLhLo32Nxa/8wJgLWp367Uy6+JGg+RR13vHfSW5+r77JkThH97BCjDbrkfFcwS9WunystNM8NRSPPPQltUq3FMO207kQHi4jOhgVezifiw35Fhj1CMQGGAfXyw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The input loop stops when read_block() returns a negative value.
main() then opens the report without checking whether the input stream
failed. A read error after complete records can therefore produce a
partial report with a successful exit status.

On Linux, pass a directory as input to reproduce the error:

  tmp=$(mktemp -d) || exit 1
  cc -O2 -Wall -Werror tools/mm/page_owner_sort.c \
      -o "$tmp/page_owner_sort" || exit 1
  mkdir "$tmp/input-dir" || exit 1
  "$tmp/page_owner_sort" "$tmp/input-dir" "$tmp/report.txt"
  printf 'exit=%s\n' "$?"

The read fails with EISDIR, but the command creates an empty report
and exits with status 0.

Check the input stream error indicator before opening the output.
Report a failing read and exit with failure, leaving any existing
output untouched. Preserve normal end-of-file handling.

Verified on Linux that the reproducer exits with status 1 and leaves
the report path untouched. Also injected an input error after the first
complete record and checked that valid and empty inputs still produce
the same reports.

Assisted-by: Codex
Signed-off-by: Xavier Xia <xavier.qyxia@gmail.com>
---
 tools/mm/page_owner_sort.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/tools/mm/page_owner_sort.c b/tools/mm/page_owner_sort.c
index 89e59bcba270..d5db75df5c85 100644
--- a/tools/mm/page_owner_sort.c
+++ b/tools/mm/page_owner_sort.c
@@ -969,6 +969,11 @@
 			goto out_free;
 	}
 
+	if (ferror(fin)) {
+		perror("read input");
+		exit(EXIT_FAILURE);
+	}
+
 	fout = fopen(argv[optind + 1], "w");
 	if (!fout) {
 		usage();

