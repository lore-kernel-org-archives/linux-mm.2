Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7AE38606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 03:05:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EsiOiAxG
Received: by kanga.kvack.org (Postfix)
	id 3E2EF6B05CF; Mon, 14 Dec 2026 22:05:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3B9656B05D0; Mon, 14 Dec 2026 22:05:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2F6C26B05D1; Mon, 14 Dec 2026 22:05:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 124166B05CF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:05:29 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 8FC3EA022B
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:05:28 +0000 (UTC)
X-FDA: 85544726736.16.03681C3
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	by imf18.hostedemail.com (Postfix) with ESMTP id B85531C000E
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:05:26 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=EsiOiAxG;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf18.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.160.174 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797303926;
	b=x0pmCUXim/XuCs1MMmdnJsaAMdHAdUspsEXZVidYcRrDskl7iY+AoZ2amkWJaSw8OA/hf7
	2xYiVy6z1rG2LHHbqEm5g0kg2lJhZOdDmJYqceW5HUbd4hUp08jbS4A76+1a5VKKzBZ1BC
	v04w3vVSELhEIGyETnSOEv+7JGQv0ZY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797303926;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=r1MBl2MT1qPzGq3AbwgsqDNc/m4QyfOLSpy4x6xNp4s=;
	b=x80M1eA3uqJ9NzaGUOkiSgsjfBMZIgucH6lXvckSSS3xJE3vbrJ6LTzEz5EQRFYmyX3SRp
	sfcBd+YjU2aZQGGZj7Rq5aZnC5BCaahRWDPEK7dhFfnHhUh4Fw60hlfqrkzAks8gShh9a7
	6b2y4tBr6s50XxBZA9F3G9GT3GWKxuY=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=EsiOiAxG;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf18.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.160.174 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-55eafee7931so2337681cf.3
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 19:05:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797303926; x=1797908726; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r1MBl2MT1qPzGq3AbwgsqDNc/m4QyfOLSpy4x6xNp4s=;
        b=EsiOiAxGzv9zF3DKWWvdNdO4PRIzieZeGHe5uZQOFlnWhqi7Nvjhb32U2LU3EhxB7S
         WJcN0aaSy+kX7zq+nHd1+cLtmf0rQ+tta4w2tukZ5SWoBXOd9/rSYBTiEa1GucR8J1ba
         yDcDFFtzfgh747j0NB0PS4OY5rcmDVPFQCYfYY/r+dRTiljQe+67iCRv4LrNK62U/nSL
         TOeQCMhOM/Vd+BDzzLN7+2rEZHTy3SupskrkeEU/aP6+dseXHwo/dO0aJLGfZ3lXMyyw
         kHBvCYArgJjghLBeOCbdDnlAO+CLZqXka8NnvbeMNGoGHFSlRKbFng4kBLWIPOQoBEso
         NRiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797303926; x=1797908726;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r1MBl2MT1qPzGq3AbwgsqDNc/m4QyfOLSpy4x6xNp4s=;
        b=RWRIbK8eX/ACShGglK7FsQVJL0ftKwLOL4tNP+ebMDTJcR7HJA2m4xXxmYXQi1hksR
         X0YoZtrP50ADKwcXgRYkNDMDufyPAiN1wFt4izFhh4jS15IjM89jukTixXsivGcdaBtD
         QnNEeghc/NHSDEwcRiiSht5fvxrih1i/mvm5dtE2OSibezSVnqnLonWsZPYATkWsoGjG
         pOwcyCTEefmRO/5Psc42LQq41Kk7XLNhYhAzkGOcS0RroyzTVN6yRyq0TbjTSDZWW8qX
         mQIqmowf9jhfpSlgsffaCeasp1yAs+P+r+jYPlBRoAH+oN0woZCuI5jqqLfu0Xria3MB
         gN+g==
X-Forwarded-Encrypted: i=1; AL+hErGKiUn2594OwCC12pQOqwE1azzsdB9O9GFXF5rCYR2ixxzhNvZpZQhQMw6gSxfyvSged0gbZoY09w==@kvack.org
X-Gm-Message-State: APuU4Z+O2cNY3UzaiBzwN309tx6LmH75ujJj0Z4nrqMpkdX4IJbb/ZIZ
	8L0WGru/jYtWg64j3LtzJycG4XLEbJTJsGRWTyJ0hj/pJumXJno8hkpG
X-Gm-Gg: AZFdTZdy/GfcNMBMSV2DipANjum0WeEGEC/BeOkw+huPVW3AFmYDaMVuNJmwJplGbt/
	/J5ptUMuU17fL42QEUmk6iObEKNptjQ3rYLIa7tB7CO6yoWIwPAdP6YVyfpLRJD+emTMTQakdpW
	DLyiKEYEffOzvles5YJ5lHLzkuHq5yhr+qNw/1JTThCuB/HyOtxFSCwKnB+UOajDXj6sa/GCWb+
	KceNdscnLPZjjX5w/17LSCdedHBYKK8MZZxnfz1TLtgd/Ntmi2qmK+QHG3W3Uk/YGntTTrdJCZl
	guRhDKjPIsE0tiPUsc6l8zkjcciUvmNJExN0YHqxJhpVyMT1+/84XoxL03IVb7KsWzsEUiq8yQx
	/NopXZarklsXwxjGVw6c9Ej2vrohiRIvYxffgX0RtJjsRLpGnM9a4b9RPuW0VbNOOAMQ6uFgpmA
	1uhQDVzCo+RAVfHR7iUmMJu2sm6FwLKKYyDJh9k3DGCVZbxe5AiPJStufVZymB6rzDTVrlayc6S
	vry3As59YMmClyZrtPj9y5rYDWP16DtajbloDUu+wYXGeRVCegO4mkC+XHXNKDXo3oSEnpL0wLP
	JosJY5iUoURlMz8vdS9deZQUM4z8g3rz/L/tXM+s0y1grQomBPiFcG5g1BpngZSPhDhEXM1MYEa
	1CtPcGVIweXlRxIZGSPXmV2G6Xw==
X-Received: by 2002:a05:622a:191e:b0:535:a5f8:a5c4 with SMTP id d75a77b69052e-55eab5e2adbmr158956861cf.68.1797303925701;
        Mon, 14 Dec 2026 19:05:25 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924269d64acsm1422976d6.10.2026.12.14.19.05.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 19:05:25 -0800 (PST)
Date: Tue, 15 Dec 2026 06:05:23 +0300
Message-ID: <966c1926b1819425381fcc851459e828.ndokutovich@gmail.com>
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: David Hildenbrand <david@kernel.org>, Oscar Salvador <osalvador@suse.de>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
 linux-cxl@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] mm/memory_hotplug: add kernel-doc summary for
 try_offline_node()
In-Reply-To: <c25c2c76-5d0e-44f3-b29a-4a5da90b3b1b@kernel.org>
References: <20261212201536.20-1-ndokutovich@gmail.com>
 <c25c2c76-5d0e-44f3-b29a-4a5da90b3b1b@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: B85531C000E
X-Stat-Signature: jkkfakyyzqbgscq7tpxidmaoyeyg9ek7
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797303926-637117
X-HE-Meta: U2FsdGVkX1/+m82rGLBnk59t+HUsUeMRvjfvXsV8Db5fB8yAIJxy4XIOt8UWteXmdwMgbXZ3uD6CBd2eUWfhvZYCV0VfFfAL1Trkh/KXM6Ij6jD8EdwdAeVOFz5gUN5yVi1oa7+Ds80QJHFimwCpsVeH6kPx7DFbQN29iil8xA474kpHLGV0+LMPDkPnc/gqoIlJIOVeUMZO2hwL7wLn2l2ZL3pJOPBBkLH/yGcdOml9hxu0iJWvaZOR09uJSJrdQYBsWZLSpBqRZjhFejsfeOpz80eh2pMJiKSz4pAvv06pnZyIx8Pu1aXH2Xi1dTIRcjee4UatZe8jP+LL9YohdywN8BIcVf7P53hsNuRrLBKm7d6QQ3VW3vIls8F5ciN53GkPakc12yFJLa/Mtrv244Goe6Eccr3Y52LgH0q2VfGv+xpreQEzV4PaabPhNH2nPH+yUDWZpiQJsfCKU5fngtfKxakhLlW+uHgTHJETIcEI+3UiB7OM4cZTdfxoHtrx7HN/IZ7AmznwHIDEgf9wTwqaR2rlPiF1VWVl9lgxm9E4oaUd9XOkGt4lZp12ITud0SIylAqA61RVau0aJfcQANtC1MHXOwuB/JHBDgzyQ4RANT6u4B8I4Zv8QBj8+LrGWHVrwFa4/CL8zhNZCm0UMF9cIvwiN4o7Y7Ww2AwxZBN1WwWjs8QDYf67woC4MTxweGK2zi9Gdu+CD0lacOR5syk29CzMyZL3vxEnzgt1oRacJ1+ZG5kgGqqliC+qCczSVdptGVpT5anTkaN2rIn7j1fDBSBcJ9iroHPUWWp6frIqZ219NGRg5WGrnoBD9AItA4PR7lKQKbnzQThK/zCICMtOzGQWmKP/KtEkHRpLOZLAvW59GItbETNSAr6f0td5Ta5lnk0PHgzeyVcKfBXJjmhBuON4d/H7z6UXtAXpGBlbgQcfvpmAYCSU2amsJZf5TWq0GpiUNePCiNjK31N
 s1YhxDJP
 3G9TvkiaE3rxpFJC//dOf/5+D1wHZCraZ+Apt50zAfTFuOZ7JHRh81W4O7Fq46/POV8F93ilSt5pQyBTKlxgkgBYOZrDCAe/PEKUnBUremDTpIqJh9Gx4d+Ql/DfClHtcH6dFJ9JhY48qWeEwxVES/pe1XzcBo8kf3VZFQ2mhX/8LtZ5CrqFeI3+q7BCGLlbRkcJPCtE2zSFx9AN+3SYaLeS8fzZTWi/fT7qHKFteE6TZzCZ1uuKEnDqR1gxWFLoIT81NQnkcCzmVUH0LtdZiSMANFu+qIl7NR2k4Jj6nD8KRPURh/7AFVsmgH7uQ+9Rn1xFjDoBke0zA7bmjletqKwlPDqFSWYy7/H8JuHyft9hV587L+ZgTGyE5nHfLv3E6YxXnTDRyd4/uQKhGoqsTYQ5ZqkfcY+60kdr3Mbk8MB+lpgykddMhHPXzTt90JRCgpQr0t+BRhg+wrr1uRuj+psD0F9QtadWIP25sb144VOuq1MU1taJaVPc81X4OIcKarkkGqC5PCEmCLunTst2SD+whByWWptuTBHl0LiLkTLmOMUsyw/eE/wKkkhUG1u8vPwxVGxZyB2x98s2/ayrvMVZVQNcjpwSsf+NtPGAm+i+Ltv85+Yv8UivJie6/Ih+tpg9fjpouD7foa+D3FYsJ9/jc5jliVdWhhytNjhQJ9INnEYOMqJVWofzB6S1UzJlxC7wxg0lJuQio3NTC9h5mX0HCuQE03dD1FumRxTc9oyjEEWgGRtLkE861CipzT/wD0rQa3xEv+IshzBQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kernel-doc -Wall reports a missing initial short description for
try_offline_node() (mm/memory_hotplug.c:2249): the comment starts with
the bare function name and has no "function - description" summary.
Add one so the generated MM API documentation has a summary for the
function.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
v2: reword the short description as suggested by David Hildenbrand.

 mm/memory_hotplug.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/memory_hotplug.c b/mm/memory_hotplug.c
index b9f02bc6ed0d..b64b0f586343 100644
--- a/mm/memory_hotplug.c
+++ b/mm/memory_hotplug.c
@@ -2247,7 +2247,7 @@ static int check_cpu_on_node(int nid)
 }
 
 /**
- * try_offline_node
+ * try_offline_node - offline a node with no present memory and CPUs
  * @nid: the node ID
  *
  * Offline a node if all memory sections and cpus of the node are removed.
-- 
2.43.0


