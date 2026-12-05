Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EDC77606A330
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 07:22:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zDKaFqli
Received: by kanga.kvack.org (Postfix)
	id 098286B00EF; Sat,  5 Dec 2026 02:22:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 075456B05B1; Sat,  5 Dec 2026 02:22:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EC8486B05B2; Sat,  5 Dec 2026 02:22:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C12436B00EF
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 02:22:37 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 5B1961A05AD
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 07:22:37 +0000 (UTC)
X-FDA: 85509086754.03.75A36D6
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	by imf25.hostedemail.com (Postfix) with ESMTP id 892C1A0009
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 07:22:35 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=zDKaFqli;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf25.hostedemail.com: domain of meakash7902@gmail.com designates 209.85.210.52 as permitted sender) smtp.mailfrom=meakash7902@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796455355;
	b=D3KNcejhbSXu2wkASol9ZBRlMSEsbAeddKXSXDjJUDarrHxjtPybJeNE3Ecf81JHR9TH8R
	krXjhlrmrKyE6oPyUKDB/KUJow+4Z7bEC4CxKKVuj0o2Gb4ZE1LWAKKVdav7FyGtCAjX5k
	KU1RvcPQuli+kSQ5eJz2n3Gj6fs5lpk=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796455355;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=aFki/Xs8zc6pjZD8EvDsWIugsdacPqGS/7sb42N44sY=;
	b=SgFZE8/t4sRU14vEDOCsIBi/GHuwraGW7ZtL30382jG+QQsTVZFfrim8l0ctqhbcEn7n4Y
	Vxx+H9+/uWeyqXeSk0hxtZ6OkY5YkcCgdBe3jVeQBRTs2+4h8VgGrNKcOwWZ24tEFkNkCi
	SHEScgNPL1LpL1baS9nwVMcGAdwN2XY=
ARC-Authentication-Results: i=2;
	imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=zDKaFqli;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf25.hostedemail.com: domain of meakash7902@gmail.com designates 209.85.210.52 as permitted sender) smtp.mailfrom=meakash7902@gmail.com
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-8629ef8613aso677859a34.3
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 23:22:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796455354; cv=none;
        d=google.com; s=arc-20260327;
        b=avpZ71Giv5MdBwZBDEJZ3As5dQLXgV5jsBogLi3F8OZRyVVq38i63W0++9SgbzYlOa
         lOc+e/T8h87C3M2QNNTLBBL7bfPPHMfQJQQL5gHeOdM3MvTIpHKOXN9PLO/+dDeSwp4h
         TAYXsnxsxEBXTmnw+Jmjz85Z7qpkLQ1s5k2AQb05mT6Lnc2ULNPK0EQ5ZI+mz4CJ7A9n
         65yGLYa78qLRIyZJaKRiiHVliKlk/l+EWaKWT6kwP1UUgMM/AnhZcGbVysy6ICau+Zeq
         0XuDlGAE2CAJZ/Oeyx47E/DaO6oqce920Dqxn0GwApupn6YHe5FxYdfvqMqkWjw28crj
         3sUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=aFki/Xs8zc6pjZD8EvDsWIugsdacPqGS/7sb42N44sY=;
        fh=311xw5Y1gpPotoSwsmSj6OtEOd2+BGa5k/cwvByBkOM=;
        b=BztpqvNNZ5oPErsJIiVJH+3AFxVcbnZEXSMsqn7aqOxg+5hPmwIC6aa2lgkEKCFgIp
         6c0n64ZfQmldIF+7/z9iAiPelgsKs6Zj+OcSqsRDJohNkve89G9QaBq8JSwU5HcCpfof
         YChLaeFI/o5qFZpNx3Q6eb2EuW2JagUCE6Or7ZjJB4DQOf0jWXRwL91dgj1N6rHIx4rK
         cQrwCOfOsavbtEj5COEvApj2zYv++/pZTH2Dvsk5Z6OyF5hEBGDnJFYI1WzabjKvHpab
         3y3EmAzfmnnBS/GOLokhhxOAFO4F2EUujLGg0XLijJZSe8SGQq2KgwZPihaJmZzREKr5
         FPCg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796455354; x=1797060154; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aFki/Xs8zc6pjZD8EvDsWIugsdacPqGS/7sb42N44sY=;
        b=zDKaFqlijXSS2tnrt95kxjH8z+bTVldKWH386SfZMmJ+QVzTDyyOmdch57Ar4NQ/wk
         ftA9VthgBzV6Cb2emtOvTs352gwlSwBF3BsBrIhZeQC/E07gdzMd8cDCz0e+DCXVjJQJ
         NgZxczABIRp5xIRuviHKn6o3p3qH4jB9iE6CqwB16s92uyVOonvl7rzD4feyxRX8xVe5
         DAKZClvTOLgN1ctdOX+ono4W8OZVn91lWNAz1kC5BE38c8LQEy9CdHX9tx6KMz8dXiIz
         DstKibGNQ44xXjLuXCVmYZhKJORSni4hHtqEgpgWXRaKTxSow+FEtf4IwU/NDI1aGt8i
         zUsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796455354; x=1797060154;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aFki/Xs8zc6pjZD8EvDsWIugsdacPqGS/7sb42N44sY=;
        b=Lm07fraKXAsohF7jpMjufp2DJLJP39cf/4ropOLGc3tcNfmsF7DplXu0Y2C/Yn6jMG
         p3MMMlmRP62kTN5zfLB9pJiu691R0s8LEwLra9tWz0slLKumkUSSxsgYDIB+GuUYOBGx
         Mqr0f+SGu0kM88OIl9UWsiT/1nxukrop2/vHdCl4oLZ39Az7It6BoN8q7pgnkk/rZg7r
         aw0ApM+bcuiRKvQxK+58v2wakMds15vLytHte9luOY3WBRof6i6yp3Ufl9CPXkmQbdh/
         hAaVwYW/l+WnPlW1At7kZmB2fD5AkorsrFIE9YkOyVdSIi0j+XaA7EL8+93S3TbGUL+S
         zRgQ==
X-Forwarded-Encrypted: i=1; AL+hErHSJrsDVCAQfwIatByEpaGJ3YjFKtlR0qLGDdQZGLyHVDukHAf2EtWDrv6J51XGaIDZLSVLR7F9vg==@kvack.org
X-Gm-Message-State: APuU4Z/gfbWO6T+7HzaeL7794Nq60aMOGQxKwXg15UfXH+Yxo5G3WlVJ
	g+IJ7M+rocA4QzWvKzePhcDSVJf72h+PmRQ3cIBo1SAt1mP1JSPvOGG6cum6gSahWAPSycvYCpY
	PMHwyfw0hrWpfHVRKoVWXIyXV0c9HsOM=
X-Gm-Gg: AZFdTZfe2ZBvLnxhBu27yHWU4eOt2BJb5gZcwHnwiDZNfavcyoN042DMiryVeg2ZZWy
	dtaVFCquAbvXsqod3Cff+tCk9nfjpU7WT3qKFsYb9yVWaws1/C79XoSl/27O7zr+Mu1U6STJO5s
	0b11bEI4P5E7y4o4H47OLAbLJE6ABi/oj+gfShi7Fgxk9+9p2BLsVKK17qSaxzc91qIAnjh/CoK
	z7wl9nczyBaHSjM4y+eUUvWym3pOfLgGOl87FxbhIapW41X7sZ7SNKeI+dQqrPbvnuAjx7UH21M
	0ZGhWK+m41MwQTKGbVd3350fThxq9rCCNR1zB7QcrHqRTQyo80z6T5qJ6hrDWWxCkrs8ax/sJWP
	ahrF6ru9HhBOd4xjuBsoDvrXlFNb3kJM8y7upcdYxizB52T6KTg8mlR6TdlZByXWLh36QPTbPU9
	9Tre4RPcewoUVI0x8ltecjMNwLKVZAm1xao6TJf7cIXjRQTt06SXyVwDsOE32TG7F51B5O/1nnr
	1lAOugoBcFNv5ZXArarb3daHBVAIutrfaEfZIh5BiaQbe9Nx4np/cNzpcHDBuwEpndafw==
X-Received: by 2002:a05:6820:c0c3:20b0:71a:fb34:af8e with SMTP id
 006d021491bc7-71bf22d0f65mr3190791eaf.75.1796455354348; Fri, 04 Dec 2026
 23:22:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Akash Kumar <meakash7902@gmail.com>
Date: Sat, 5 Dec 2026 12:52:23 +0530
X-Gm-Features: Aa3M54rE3n7PNug8bbSTfbThwhfrsdJ6tDOULh0OBny47LNpjcuyyCLV7Yu0_xo
Message-ID: <CAH7bVTvP_-zAk8EqFXmMV5yvgETeoknBL1PQHktLaxvws3yCOQ@mail.gmail.com>
Subject: [LSF/MM/BPF TOPIC] Intake rules for tool-found bug reports
To: lsf-pc@lists.linux-foundation.org
Cc: bpf@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Queue-Id: 892C1A0009
X-Stat-Signature: m94bfrxu9erjc8ojf4s4a1rpiscqwkea
X-Rspam-User:
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796455355-758911
X-HE-Meta: U2FsdGVkX1/9Gsiq6igYXajejdr5FTlbj/zvT3jXcebaBg/LV3decryzZwUUjSAOOMdy66I+Q32KvIWcnsYRdWEuEqvvktvfnvUKtNl/di/wrGT7kFlZVC6DvDiiJS80JrIxYkqRGSINWwNEJqsddjA167LSxOBLyMVNdnbNPCFfPfgrUaSBYSzET+mvJa3qBhFtw6X9bPS5SyPD6Tu9Xj8OCcirlULSGYwl+U2mzj0apooBCzAJTMkWxtlK1NX7LwGi/e9tpLjdt/pLeZBVzw8DbrXCl8LHSnz8BWAlRMMOsHy/g+I/mDpykPmVoOkPVB5tot3HOZ4KCu3SMG3R5t1zuh9XhWRn+iIBlUrIpGM90aCIs3gxL5sduNvB9y7lI9E3Riemvm0qAt29+8sUmPVWPltiy/bEHU3R9RyQNleCpEizBOb4EYM+i9MvOpFhUjaun6k8RtC1cqsNunf1n5GtvQFK5feKLdDkyOUvAMSL5N5wim4ZKpb0JcAf9OJ8sMg/ORQZrAnKG0B6hWA7C+9VDB/65vS94C+ETT+vtFOUmfOpn5ovumhTQxdx+WJDJpDbcl7KOCh0zOhBZESz7p8qjhgDue94KWq+mwelNWIGUgeTR8KZcMoJ+aqMnrvRLeHAcF8/JyJW59Sk68eAIAszrHBPJSNzXisdQbmb6nM6DsC/IRfvlAoICN8yHZvtu8Mzgu+Tx3uSsJvU7dQuPHaT08xpqfp07lirtaTDGsXrKQg1qgpN3cAw3HtCCn9apYRTWnYeusb4D2oiEcOStQPD9mEL2pMFRaAkfKHZj5amXisNtjEu6H5ABONIiuQTC1iUT4uTk0YT/TrMayyBUHo8LyHKF+AEyMCujZh7Y4wC9vDGh185Tqu4PB/PzGhZH34KypIV0NBKiP5JIkKMFn4lRQQ+N3r/8IAAAzvi7nyvH3SwQHtUPPZF/sLL1ix5crN5OKLXYovWhDScTx5
 KtJxcoc3
 UwD+72OZR1xDhr76joTCos9fo7/Lmhb8DQNImK2b5rWZpNlohmjNWw7HJU8d7Z+bT+WapmCR3wzUJ5augRyubZ2cacF2iyJ9ZoeLpT266JnNEABCDl5FwZ0i2UcYTBCPHg6nFyfn7SRuOioT9tXpGWLF7QP6JQ7GCtPBPY1E5Bba4oQrIou/9msyXLRZzokEXVUOdzxUPNQnOrPaToycxG895ALG5stngxB+DOBoshuItBBDaZB7IDPPxKq8adtoziK+XUN2zbPmS21HHCl4lJ9UqN+44W4lE7grqlNGP5VFwTTnnqfbKAFcyOKQDVLCIQjiHNMA0PtI72iITD289ISi0t6j8C8E7K/p/2pGax7OT54HDbqjmPBpfH+KJaoz/OJn/YGM4brptdVAecCUnD6DQpvqWNNGlVg2OIL8izJNoYkiKgYR21L+e8s3/ofWL9WgBE7sFVvnA83bx/nuS0g3VAaRN0dV/INsdXOnHVkB7tvEzI1gQ3J+9X/2iLrEn23FCWtFaO231YeHEwZhUG+6gWurr4dWXW9j7jEXHGRqwRBqhdHsh09jjPdtgD1E1lCmZtVivMbxtiYkNLvw698vo1weug7RodSm8oMABXh5Q3zM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fuzzers and AI tools send maintainers bug reports, and a text report
costs a maintainer much the same time to check, as curl's maintainer
describes it. I ask each subsystem to name its rule: require a
reproducer, accept only senders with a track record or vetting, or close
the channel. The rule itself is not new: the kernel's AI-assistants
document asks for a reproducer, and syzbot holds reports without one in
a moderation queue.

I read 25 public policies, maintainer posts and one vendor write-up on
automated and AI-found reports, December 2024 to November 2026; 9
organisations bear directly on the three rules. The kernel's
AI-assistants document says a report without a reproducer may be
ignored. Node.js sets a HackerOne Signal threshold, curl accepted a
tool-found list through a vetted researcher, and curl later ended its
bug bounty.

In a preliminary first pass on syzbot's public fixed and invalid lists,
which cover a window of recent years, closed BPF bugs with a reproducer
were fixed 249 of 250 times, against 55 of 102 without (99.6% against
53.9%). The BPF counts matched on a repeat.

Most of that gap is probably built into syzbot's labels: nearly all
invalid bugs there have no reproducer (47 of 48 in BPF), and the Repro
column shows the final state, not the state at first report. The data
cannot separate the reproducer from the sender, and syzbot is one
sender. A reproducer also leaves duplicates: in one vendor write-up, 133
of 621 proof-of-concept cases were already reported or fixed. The
write-ups are of problems, bans and policies, so I claim no rate.

1. Does your subsystem use one of these rules, and who chose it?
2. Should BPF hold text-only reports in a moderation queue, as syzbot
   does?
3. Would a reproducer rule hide bug classes such as verifier, race or
   JIT bugs?

I ask for about 10 minutes of data, then discussion, in the BPF track
and joint with FS and MM, since syzbot reports go to those lists too. I
can post the script and tables to this thread.

