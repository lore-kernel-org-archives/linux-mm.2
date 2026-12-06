Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EB555606A321
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 04:15:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=xi6uALnU
Received: by kanga.kvack.org (Postfix)
	id 335556B05B3; Sat,  5 Dec 2026 23:15:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2E6BB6B05B4; Sat,  5 Dec 2026 23:15:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1D4F96B05B5; Sat,  5 Dec 2026 23:15:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id E87A36B05B3
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 23:15:19 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 2AE31A06A4
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 04:15:15 +0000 (UTC)
X-FDA: 85512243390.23.26F3D77
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	by imf18.hostedemail.com (Postfix) with ESMTP id 2C1E91C000A
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 04:15:13 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=xi6uALnU;
	spf=pass (imf18.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.180 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796530513;
	b=FsPV+mpqDtzs6ZVmEdgIcBk+bHf24SelEEEG3hAfsdPXLZUXvF8qCQ1o14VnEhOYK7aj+S
	9hkVQCgPRl794ANn+rG77WE+10XvHNLie4WiQVjrSL4A+yWh9Km+DueqtzlHcRxbsdd2UH
	+G72P9+9TYfO2voEkF91oiZrsdmboWc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796530513;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Tya6/fbkSuxbhF52/6hrWjFfblZiAekOwZOk/NLc4hQ=;
	b=BfYPx7YuNOvHQF97D2gqcOgY0wFJ+UlGq8DoJ+rKXmOQAg1tPdqZzPC0GyaX8ch3UvZ+nK
	TWqq1JXZ2hbAvFjH1Zo62SjD3RbU0iKbKVnzgbJpia0zs6q4C05Ul3vMJKSFRz5xT7pDvi
	lOkMpAa//wZIbuY1JoCVSkRsjcsgFa4=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=xi6uALnU;
	spf=pass (imf18.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.180 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b5f67966adso19550397b3.3
        for <linux-mm@kvack.org>; Sat, 05 Dec 2026 20:15:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796530512; x=1797135312; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Tya6/fbkSuxbhF52/6hrWjFfblZiAekOwZOk/NLc4hQ=;
        b=xi6uALnUcCaUnw2uJET1Nagtv9yu1l9PLzZBftNozbAT+MRz2PFMkyItWXpmK2fQfp
         KSaiW6DGBXGmd3WwhIwsrI4KrbLw8GGUv6gxdWpNoJBXMkRRgg5YppMdFuz0U2Enx84B
         UeNI+ymG2bEd3VxP+G0SeHGZKN4aUVnlHqS5E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796530512; x=1797135312;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tya6/fbkSuxbhF52/6hrWjFfblZiAekOwZOk/NLc4hQ=;
        b=lIGOzFVdy57FGRG7V34FkCZGcqyuXEbQIRQyZRjLc9TtIxpp0qmyrdv+srL1+jnYcw
         XGU+BWbKoahXCfWPkfn3XybD1/pPxRX/VDqgd+PzzopdFErmGcU6Zeoqngxr6nw+T8/j
         R2yN2fIQPvAe9LF0z6R3Yo7euVgYY996J0rwZw/dbn8XwnBh2jgCG+V/3o9eQDqvHRue
         tLrB3y9GkditgHTZLqrZYlakHR8aKujrh5FdoUNrWrZvD5nqYMwWiQR+LfNXOzHA/6+u
         WSyUAA6gQ8Sj4pJeBmJavTr6wTgNAZD6SmyyLURQND5GM20cieNs+b3gQoj0CwhramN0
         rIIg==
X-Forwarded-Encrypted: i=1; AL+hErEVnnJKAL7yl2bCwKq9bVypu/a7lDoBIyLIpV314s8oUw5bQEL7yFkquauvhSC/th02jZIP9eYieA==@kvack.org
X-Gm-Message-State: AB4q+uGF9J1LaTorBBEfyJCyVCxfI0QhMl07WX9SRzQla6WdHdg+uqbu
	NNk6QMOPEcJk+P3nq62WiO8g6/jgzJGOPSfnI03dLHF5OxXHJOw2qVsPEGhTyaCelfg=
X-Gm-Gg: AZFdTZcVD+8yTnhSQKRzK3n+UDJ76mNfl2MfuIUD+B/fKBcZ6amMRwHuCAMnvGA90u9
	02iUB6sSBdQ5UKDLmYFYu4oYBGsNiDofw1DbX3hS4z+fsrG2Fo2wtTR1iYluLDtT6HOqar/NIJ5
	5kpyAxeyJdXdN03TmswtL2k1GJlkr2sz2CelwMK6xIsAu/wU2B46RDI0XXWy/0KxF17CMhwLzrI
	G/xa4DDnE1EoH9oat5GaYxlHCrPCrEuHpRuAGIQ8rV9P4mgo1cEFEP51+N4jWDLXIkAd5uzsF/6
	GKpUaK7Fz+yM526pyYA/Cig9YixDODwkMb35WQO4kxfYOmFRRmNz9EE3TAUnWCqhUzx5H8qwFiF
	f31iYbBWQJtjI6nJfknsYnlm+P/+MMvQ/TyH82CYzbF6fICqc7Ac+7zZCS3sUSTn6ZuZX9lj2rL
	kfsuifseIwB4VqatHeihk6xvgXsStDR2wj+35AtKDGyF/kyMRCCoodAl6c0lNqWpPEJLmzRNnPt
	BYvSc04QFQZKPd7RvsmJuhqIYygxY/90tzO0yxVDHa627stN6aRgy+N3PyuAK+t8xgagOgc5huj
	aN0YgWxnXF2H4tGYfZaVY4q0lOCETbfQElQnjCxg+LaPBWAE8xKMFID9prKQJ/bdmSueYIXdQy4
	Qczra+68WP22Y7AbtR4unOjmlakZuMBaScdcK8osXeO9TXEtacTTKoJB0wDMb7EuxXpURzESTqU
	oO5NkJImYdfH/aWBqr8Fjkoco4Bjp8OwJ6xNPTONRmWY8WPID0vmCB4tvpcrOoqS1D6uag8dOpT
	8cFeFRO3eUwARIkPPyDQ2M=
X-Received: by 2002:a05:690c:650e:b0:8b4:d6ad:563e with SMTP id 00721157ae682-8b660d963dfmr32123287b3.52.1796530512276;
        Sat, 05 Dec 2026 20:15:12 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b66086858dsm29075097b3.7.2026.12.05.20.15.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 20:15:10 -0800 (PST)
Date: Sat, 05 Dec 2026 20:15:08 -0800
Message-ID: <7245c6002eb6c29d2792ac55def190b475f439f5.1796530230.git.chris@chrisdown.name>
In-Reply-To: <cover.1796530230.git.chris@chrisdown.name>
References: <cover.1796530230.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 1/3] kho: don't use is_kho_boot() to check for inherited
 bootmem
To: rppt@kernel.org,
    tatashin@kernel.org,
    pratyush@kernel.org
Cc: pasha.tatashin@soleen.com,
    graf@amazon.com,
    kexec@lists.infradead.org,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com,
    sashiko-bot@kernel.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspam-User:
X-Rspamd-Queue-Id: 2C1E91C000A
X-Rspamd-Server: rspam03
X-Stat-Signature: rpkqpp3zanp5g4uz4gpm94x49mxkompe
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796530513-944124
X-HE-Meta: U2FsdGVkX1/iqxproVIG2YFIOb+KQBX8RosWEQblvEGtArhEInVTiCijucs5hVYf78/lusbBguMdJ8YP4OkcZ1PuYnRZ8jC1vVDKl/yXm0Dtj0Q3Lf1frFnW1kZ3W1c+lnChJX8VJdcSEOlEwP/VryqGCLjftZvbwyC8gbtDBkNMvVX4R4KUDt99VQLRN2/uCgGN5npWUGjgkN4lkTcQ+fdbrLANQcKbTVaxc0yJHv0Ca984ONnGCUbc3tfUlJQWwT3eSwHVyKhZ3jFJWdqM+bwgh6cH0wvJpElIKVmfF92Ivzjo8Rv+qkqAtuI7SaKa0oNXbl1U222CQ3nkNI/361S6O2xKqCB6dinkmTKFsuEQMAQciWKaQHw4T/obnyW00s4fnnIv7msXjZYJ+qVqMW0fyGeuPnZpeRekj2NfLNKvF1S8+eR6CHEGjDRsxCHGCFRJcAmvFeIDqb/u5ZGnJdSs7tXkQoGS8MaKmhU0dJUXx5WtzafuGbqw6HAe7qkbbRA+Uflg5hU7Q/6i10c+yWGL67xvhgKhitwTbBGIW011RS9DtQbXRQjzQcocNUzgbPOqWTzSObCSojiVpmiFlvC0Kp773EL/TEz92lL1nkbxPCi++TVsgFqe4tfkMg8GA4OBgjzVhbLmmk881U5QqiwrA1SCwZM0toY6z0D/RDTeRcItQzBKp5d6FIHpV8rmbs5cRnyghtVPriuwEJ3OQ9MRe41mPKbo8lzLyVwrTde8wT/LzVq/BL8c2c17Uq2kSaMftF7KQy5uIHa6Hz8QOJyAHmmL1YFQspIBRZ1iq/f49mxbFcoa4320EQXauNCpOndBichN7R9aZDWYIVynoGdEF5/RzH8Z/X46k/U7gZPcoWWqNQzUeJCQbi8j3zHZ6BvlitS/NObxH+UklV68gaegs6En4NUSQdJ/GkYPONzxZzIyCeJLbPyzPmzIwMwUneOeJFm6JV2CP3lwDNb
 Uj5UryZj
 wUpUXJ/MgkIVLx1upKqz2tX0HA2pkWUK8ge2SJLstl7OjsO3nV2dr066hlehJH3bnQjkUGSrBu0Kl3qoxomIMKNCFnqSLJRkUmzK5G4tjLd1Oq6fp40sRucQqxjWgVKuYcqxHvI15TfjNZ+Jxu296liQKNHxWiR7mV4xRupVC44XfqCdBgWzlVaRsqSkQSCma8Rm6tkPnGXD31ZTkrRrMjPm8Jhnt82kvlM35/ZbEUdaotZedmYfFZa4d7He4UJDrF9iU0FsIXfIHx9gfiOJ6gBsKfvvovdz1A2Wic1JM+uyDIBXs5SPSL/kUzLV9FRIzXaZZjdWQRS3C2TRp0hDSUUXpsv19SboYeM0lAiWCxGGylmjKyqogYhX/uTzI1fiQSkPWjZLyIxkv/kEkg2cSVgGNpTIR4WoO9gfKWSCUfrwL6cdK0oMCFRLyTF74PR+LjO1gZ5H+TWhBrpxqkJ77202rcxTDE/GvE0gKDZB8iDJuK4k0ZY5a594ZMU0B8X86ExAA826p//gN7d16UwUYYgR7iwOHNVh+Yv45o31iREl+afZ1BSP7M7HZa/RoDcTft5ULxTGLVKE9eqMAO4Z48weSqvWlclJ2DMOvtnp84q16FbYLmLIG7QUKQg0199UNnezbropdc/hKcBevIOki5YrQI7zk388Ad2cvHu7wcuypwkbue+XgBvr5n+AOWxL72YbZ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On a KHO boot, kho_init() adds the inherited bootmem areas to the CMA
counters, as nothing else counts them. If kho_init() fails, its error
path frees the bootmem areas that kho_reserve_bootmem() reserved, but
leaves inherited ones alone, as the kernel is running out of them.

Both check is_kho_boot() to tell the two cases apart. That doesn't
work if the handover fails. is_kho_boot() is then false, but the
bootmem areas are still the inherited ones. kho_init() would leave
them out of the CMA counters, and its error path would free them with
free_reserved_area() while they are in use.

Nothing makes that happen at the moment, but the patch after next
does. Test kho_in.bootmem_phys in both places instead. For now the two
tests always give the same answer, so this doesn't change behaviour on
its own.

That later patch is only safe with this one applied, so this has the
same Fixes: tag to make sure that a backport doesn't go out without it.

Fixes: fc33e4b44b27 ("kexec: enable KHO support for memory preservation")
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/liveupdate/kho_core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
index 15fb892a4412..342099d4dea2 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -1901,7 +1901,7 @@ static __init int kho_init(void)
 	const void *fdt = kho_get_fdt();
 	int err = 0;
 
-	if (is_kho_boot())
+	if (kho_in.bootmem_phys)
 		kho_account_incoming_bootmem();
 
 	if (!kho_enable)
@@ -1965,7 +1965,7 @@ err_free_kho_radix_tree:
 	kho_radix_destroy_tree(tree);
 err_free_bootmem:
 	kho_out.fdt = NULL;
-	if (!is_kho_boot()) {
+	if (!kho_in.bootmem_phys) {
 		for (int i = 0; i < kho_bootmem_cnt; i++) {
 			void *start = __va(kho_bootmem[i].addr);
 			void *end = start + kho_bootmem[i].size;
-- 
2.56.1


