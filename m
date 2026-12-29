Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BBA63606A683
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 15:05:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UJZ9jMIX
Received: by kanga.kvack.org (Postfix)
	id 38AA66B05B2; Tue, 29 Dec 2026 10:05:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 33B9F6B05B3; Tue, 29 Dec 2026 10:05:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 204406B05B4; Tue, 29 Dec 2026 10:05:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D98406B05B2
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 10:05:30 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 5A5BF16093D
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 15:05:30 +0000 (UTC)
X-FDA: 85597344420.10.CAC3A1D
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	by imf02.hostedemail.com (Postfix) with ESMTP id 76A9180011
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 15:05:28 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=UJZ9jMIX;
	spf=pass (imf02.hostedemail.com: domain of kazuruuni@gmail.com designates 209.85.128.50 as permitted sender) smtp.mailfrom=kazuruuni@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798556728;
	b=xJL+Zi7ENC/pLK/hNDtcjNJ6cwKm0WOEcn20ZXprL3FWBfuoTnVpLNYBqogsWMUlwtue8d
	qnPvDxGCjZKpWei3jjU8THdCNSqInXc45d1VZgCLa0cRaFpGoMM8SjZGNvHDqBXW/H/+pZ
	AuCrTr+eBqDTNLJWUEvDeuIocd6sP/w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798556728;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uTHxtCrO7FOSULEpccPl9sfouG9eHsYWIpT7q3DSABE=;
	b=s6apJdtlsnw12oV/vMqsccrLwWwW20aneEtOXPQpFZvzo1Cbbm0KRQ2SlflOCnGSDjG95p
	EG7in0PzkCTYbZdOXjOAEkq5oHz2a24THNtnZ+70w+qwlqXjcGR8jJni0UN2795AVIL51k
	fx1iCbJsTzBQreb7svKbF6+YsNoLh88=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=UJZ9jMIX;
	spf=pass (imf02.hostedemail.com: domain of kazuruuni@gmail.com designates 209.85.128.50 as permitted sender) smtp.mailfrom=kazuruuni@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so54112255e9.2
        for <linux-mm@kvack.org>; Tue, 29 Dec 2026 07:05:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556727; x=1799161527; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uTHxtCrO7FOSULEpccPl9sfouG9eHsYWIpT7q3DSABE=;
        b=UJZ9jMIXZlOK3K7jWmVtpq54FYgofMlPLtTnAHHpXukygsluYeqaY64l/thkL1+t4j
         wwt7giCT2qg3tKLzcExn17PDtWPpYD+tcWMZo7YPF6GVXceiVIedoKfq7HPsRXyr45sb
         hakCjiU2Mkk7m8eY45l9TwodxcUAEsSFGokLoQainwo2doduM1g5oSqzOIS7cGsSxZ+T
         Qy53ZEqcY2IYS40Jv7NqFVQO71PFJNrE8hwUMwfNP55/fqrcGfb5UbH+1V19h/ym1FMN
         PB3a0nxzlww87mSyHNriWQRilpmkeNIODUbt14qDAXl30N5Zoz90erQ/hpJ7utMDdKpz
         Re5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556727; x=1799161527;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uTHxtCrO7FOSULEpccPl9sfouG9eHsYWIpT7q3DSABE=;
        b=teMQEpRofCobanKoJ8xelZ42Vdq7R3Fu3jZo/hIC66QjLexPROhFpSmSLLiyfAjSgD
         YTwNWk50GeSg7JXXDY8mBOKdTNZHa/tQelpsD1XGEMM0UdyJI/GbURBS8jhYoKkT7xI4
         nlZewgHlO/06CNVm1nlhzUxwfb93man5jPcDS6oqyfycWuqdFT8Kjg0D2rBjUJLlGIrB
         FNh06zbSTUU09RVgyNJlb6uz+mx1d3yLtTAVSsClAUvFFzuUGjxely25zpaWC+YV8F8+
         y3cUT6vUI/9xJuj0GnBVeE9VZyiHHzvREQwtqqwefA3GkNjP7H3514s7p7MeGMvpLGPJ
         JR8A==
X-Forwarded-Encrypted: i=1; AL+hErEknxHS/+bU705NWH6USCcrCyH2kym8ynzS2Fl+cW6NIf9KOYABuGeWYOgdVWfWrVOp5ibF46RvTg==@kvack.org
X-Gm-Message-State: AB4q+uGxNF4kxRL/Psa1+aUqQ35FSqrD885oPLRZq8zzbdx8LLhIV/r1
	XYn4kVnyG2nF51ONGRUd010M7nO1kcC7SBMuyOvOhZeVrfQsSt9LQy1o
X-Gm-Gg: AZFdTZevVNQf68M+sbTCu1ghCGaUFddRNh51zW/f5x7QdPOkvH4NB9AXxdv2gM/aen7
	BQLKfByPkh/TZIKQH64m1q0TSbekmEPTY7dwXiiouW0TRC0RJKjtRY/D2ZuJgIOazWdBeaujtcK
	XXrKMF2wfEmoQ8YqealaKTrsG9zB7AH94qrb86i40FFWawgmliOBTgTY3cCgDNmF8q9A/WkjCg/
	NzkHQDqQX9IaX3mYBULW9huxkBxQgwkDQ8IlJmgkFzhGV8GbLWkx2ff4UOru9Vrc2Sn8MdW8dJe
	q1k9WgXd2XszErDpZ4qCRAGFxpkp1UG/qWPcYFy5MXaW5LUW6T0wIwHqlc/NjnEhp5NhokRq7ys
	IAIhVJK00n/QRnYRpEy00jHVo0wgIXgDExLKlpd7KSDeLBlSvkox+j90NrCOj0NQEUlnYZrpQ7j
	KOc55aLKEEsX4A9S4ebwfD18WRumkZNr5bFWTKtWnsDoZZV77YQd8NuGGKtSykqY69+EuGUumQ0
	+3mjSyhU5Thtzk0s9JDDjE50ikg+SyaH41UhkGSZX3i2lOeVrKFcjaW4vaY8YrcVTMKwQ4b4u3J
	GwNuQWwczO6ElWJtw2idcUy55BcMrMn2gfHBYCIIGEYVLcnC6l/BItzYyzevFmX1UHFETnmpJac
	On43V2Yg2gVfHMfzuUxCMji+rTqLzgpNqc2ffTiYaUnXPfHQQozHqU3qhDVmttpaEJQKCicfQ4Q
	==
X-Received: by 2002:a05:600c:1989:b0:4bd:9efd:c3c0 with SMTP id 5b1f17b1804b1-4bdcf80cfe1mr380875615e9.0.1798556727039;
        Tue, 29 Dec 2026 07:05:27 -0800 (PST)
Received: from Developer ([216.234.217.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm845813615e9.13.2026.12.29.07.05.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:05:26 -0800 (PST)
From: Seke Kazuru <kazuruuni@gmail.com>
To: Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <tatashin@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	liveupdate@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	regressions@lists.linux.dev,
	Chen Pei <cp0613@linux.alibaba.com>
Subject: [PATCH v2 2/2] of/fdt: warn when KHO data comes without its boot memory range
Date: Tue, 29 Dec 2026 17:05:05 +0200
Message-ID: <20261229150506.1644-3-kazuruuni@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.1
In-Reply-To: <20261229150506.1644-1-kazuruuni@gmail.com>
References: <20261229150506.1644-1-kazuruuni@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 76A9180011
X-Rspam-User:
X-Stat-Signature: hctyc8oajr5moygpw9jhxy77eh6dbr45
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798556728-164142
X-HE-Meta: U2FsdGVkX1+eRjllzrtVtfLpDKWqKjeeAaqL8joCsmK8UOlOgE0eWAJTI32nsKQEMBpowGY8MT7/mcAzleKApzUDN8S4coyECbKTFoYgRY96w+P/EGxX5tQv8GeBTwdlSb6TwjOQ1bGfJyTiqEUf+XCTVk9ckSkBAY1yOjApJEZUFkNadIJXAQ+XGdk3vJB6qWKn4jkj5cqWDeiV8bFVzCFT58GnWDJGc33Ep8SNwri2NZNe0UmKECcGBYaJ2jtW8QSy+F05VOZfez+aPt2ol09s092EmXcA2BHosCuC9F9CF/68b5RqL9Yd9YhqcWzTwcCe7OOMu7bllI+s4SeyPhpECkfzEegKB/GjjkmiD3AkQW4jzkNFIGwI/S/AxGit8Y0+Rmdm/jfSJrJppoOIXs9wM78oLgcAjMmktYZn2uzmoOwwhrIw6Zgx9/lgW/D84nTHcJx9QjqSyZidtZsa2M1rIA383BaTL/JlJM1p86IqzuEQV0dKXM0PQMJyiaSfHO8N77dmIhXPXCtxdop/J+F0KYBpB/oJv5rXf7npJlqtgytHNs4MR/8GZHgp92HpNXoKKm39IKDGOcdoNFl/UTsTe8CegKLcyhHL5jTPijg3mlZmKtQYEMZXorA3idczrSe/tQbLFd7VLyKGVrTEulJOC7PikswKI+/83ib8iN6IyLK+xJFKlaDO8tzBpNijOzWJ84D+jgIsxo1vAgB1KPMzAcGa5TP647irMKySxmiN9/TBn18E3RYI0wsX27JzhjnKYKjapcvJreDfEevsU4D7BlJKnR1cnHXLkH/QQU/qJZUvKKHVEExD8vd9LBdLoJS7kMBjqMQNTT5daimB/PxSptJgYyqnPd1IiBEsIeCTmyEQ3vxJRu2x8sV8T3cNWMMcpjN8Hk2xL2+cGHyAC8q5Auzbu0alCp7GE5Idhw4TACH1KWghbkz0YK935oj63ykXrih8ElRAqw1mY0o
 K8dIWeUt
 SUvvNlRj2i0L1x4LGbVq8RaCeCh74pszq+dWZdS7THarpw4NpJ0tP67tJKNXD1K/SnzEFbYNCXxcC6TVO/FY9TjvCCiXu57mAbNI/BxJ6I+379mUIKKoVGHXizYg8bnW+gwOaFpQ6y/uSe6o+lVo9y9FVFoUap6uT36D7vR25Iv+bZUbRwA9KwumiZZdFJTT+BCLBAUUvVXL3ZOFjyMqYJ0NJxPWTNBqoN6yizvdv8Hc2VzPgx5/nweOteIN0YKMtbKrvZWuiqcIua2LoM0T+XSRjdj3cseO3t9PYxe/AKDiB3174jCmovn1KcnsY5cHqhWz+59QNZc7agYgzul2FQvnluFMrgZUQcfgo04LSvurSAElYCKL9q9LbTwDiMQrlSqFzTkKe9owM2OvlhAagwBhoGw6ybKKUCwfGgP/H7Jv2vJfZ8hQT1X8cQiMNL4hxejXSMsuPCatsPmP/ikkJ4tT9wSObMYy/1L9cjjzM9K1BoPDroaG24ixno2GSdkKFRWnjyhRobVfKGGMng3vHwFZSqv4vW/z4qWdnRg5sOtB2V7poXw5Z4H64WcPTtw5IQ2mGC2rKXmMtQOohS/+iwhQWpziInczvHRLfgF1+BefBtWCZBXiquLZT541Kus9Dqc11
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

early_init_dt_check_kho() returns before kho_populate() when
"linux,kho-bootmem" is missing, so the compatible string is never
checked. A v7.3 kernel passes the range as "linux,kho-scratch". On
arm64, a kexec from v7.3 then boots as if from a cold boot, and the
preserved state is lost without a message.

Print a warning when "linux,kho-fdt" is present and
"linux,kho-bootmem" is not.

Signed-off-by: Seke Kazuru <kazuruuni@gmail.com>
---
 drivers/of/fdt.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/of/fdt.c b/drivers/of/fdt.c
index ecc923102..01c82770d 100644
--- a/drivers/of/fdt.c
+++ b/drivers/of/fdt.c
@@ -939,8 +939,10 @@ static void __init early_init_dt_check_kho(void)
 		return;
 
 	if (!of_flat_dt_get_addr_size(node, "linux,kho-bootmem",
-				      &bootmem_start, &bootmem_size))
+				      &bootmem_start, &bootmem_size)) {
+		pr_warn("linux,kho-fdt without linux,kho-bootmem, ignoring KHO data\n");
 		return;
+	}
 
 	kho_populate(fdt_start, fdt_size, bootmem_start, bootmem_size);
 }
-- 
2.43.0


