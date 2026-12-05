Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8FD86606A31F
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 17:17:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sPDRDvtI
Received: by kanga.kvack.org (Postfix)
	id B0BA56B00EF; Sat,  5 Dec 2026 12:17:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ABC256B05B3; Sat,  5 Dec 2026 12:17:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9D22A6B05B4; Sat,  5 Dec 2026 12:17:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 81C906B00EF
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 12:17:28 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 8569C1A0634
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 17:17:27 +0000 (UTC)
X-FDA: 85510585734.28.9A3F848
Received: from mail-pi2-f8.google.com (mail-pi2-f8.google.com [74.125.227.200])
	by imf14.hostedemail.com (Postfix) with ESMTP id AA8E9100012
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 17:17:25 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=sPDRDvtI;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf14.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.200 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796491045;
	b=ZQmyrD4OjZ/oydpECXgAUOymHpIX3m+8QKN3DJRMDGI9+TahUtfa31CqKA56CawYKDT0WU
	qiGmATw6RDgo3e9au8kLzEYHxe00YnFhQ8Ykeqv6I3go+aEnBCZmQbYcKb0u2cfYsTc5il
	p2k7dxKSgC2hmecuSTgwHeGsZhYUBHc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796491045;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=R4mtX29v9nr9v6v2eho2JaPE1PM4tGFQQnwzKVPnzt4=;
	b=YDqnNPUdFuv2uC8hTNsqLHMX7ji0I9NoiF454Ir2Cb2+qbjw15Lu4NXLQmSEm0gJqpkeF9
	4Y5d89gIP0ymxTFwu190baf8Lg6lQImsVxGZIefB81NA3Dyp6pmd0NLuw4Foh90hIweIqN
	GxyWVJ8L/q8AeeLqLDrswk1eUxr/Ha4=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=sPDRDvtI;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf14.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.200 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
Received: by mail-pi2-f8.google.com with SMTP id 41be03b00d2f7-ce13044ebbcso212440a12.1
        for <linux-mm@kvack.org>; Sat, 05 Dec 2026 09:17:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491044; x=1797095844; darn=kvack.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=R4mtX29v9nr9v6v2eho2JaPE1PM4tGFQQnwzKVPnzt4=;
        b=sPDRDvtImKEwiPG0l3rd4/t3a5FzczgPVgOeMsvXad9TJLFeyuWUzDNdQ9AI9XgLqp
         Oou/slznnxVC11DBbGLbPvqNMiQE7AvK0yjigTunkqBCSvZctwybViV5/FsXzA6waoR7
         IRa2GqZlX078m6GEkykJDphg2J1Srn+06dE1hyAU0AkfvS8PsYLf/asRlfYseK2/uUuL
         iSfQsHzr4M8dB/PWajwHCmIprDQ42CQ3+6BONnuYSyERJIboQ9kqGVQVTj7PCNBQwEen
         wEeWKtJXF1QUjD1r7MBvBRAftszcruIu6bWcO7Vv9eRAMK6ONB3BN4cNdeQ5skAOtKND
         JFlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491044; x=1797095844;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R4mtX29v9nr9v6v2eho2JaPE1PM4tGFQQnwzKVPnzt4=;
        b=jJilAZuFchXpdKfz32/8bsRro+nMaZqu4u/Rka6aP4mJbIPl6P4HqWTMjvRV+CyeIv
         gR9hCnbamy312C160UQJaJ7e5isOYXedqULXtHbS5DS2fuzBo1nX+PBokHS/FgEKpPh/
         yfo8B1E5kftjsqTlrt8L4OmCVltOmmGFWuTO9Uox4mDQ6T3ycZacArDMhJs0p5nKlNnc
         eukE5DTxL2AQwY32+Svkf10gkQUMuUIXg07HIQzpHSrak0toRahourdAsoRwqRDtqHFG
         aFWu8eWLxgQAxsFKhVMTA4Ms8WyHP27tQxewjS0UmL5VO6LvD+9v1ewp++FyyxlVEB/W
         427Q==
X-Forwarded-Encrypted: i=1; AL+hErGdzNfDUlsAHFpAX2JaLYg2zMNK6pfVSV+DrgDEOk9mH4DAv5xKWvwEljps1vwWvWVLInPlUiWSfw==@kvack.org
X-Gm-Message-State: AB4q+uHsbg7dIDbdE5Lv9UroFgBSVWax0uLzjgCHXczSz3zn/CgOjOq8
	/prAx5ecdrgTNhus6UXKdOlUanIPBGSOCHK3oeCrXShpw0py8J74WuAg
X-Gm-Gg: AZFdTZfFaW1uKgGM+Oo0At+MuFN4ON2cPZs21EcuuDKv7+16pv0U4bLJEVZV37dZHHd
	u53rgOvfRD+HQgGZG75jsnWpmfgp+PGWZyNriewcFLZbF4kKMoM4vsSLYPiwoYIn22UzHxZe1kv
	B5KNm2inGNoCBKLh5aeXWl2IFbczqRx+VUYDtaq6RhH7RNVz/za8qZKtC54gG22JXSQIA8EL9yK
	tiUMD6uDo6QdFmrd4Xn4oTKjut0fuB1hASme1sR+gYaN4ZNf5EFf+K732JQe0I4qUBmwBWqgklb
	1MlGdO1L0OMv40gMQQ6ShyQrA6EYnemyML1XfrKDWEVQoHT8hRrg+/SyiG3Dxq39kXGUXP1WMtJ
	rVJxBP2iSCeA4J6AnejQWLSIkqMuKZ5cZ3faOlOdjLypCe26jxmRd/bd3VCA/QE2BgWXUXLg68Q
	zneY4c7qu3X4lt5NiGzY1GAeNfAWGzop+jwVyQO8AEGwrl48VwMwUONGZRNZ3jj0NU2iaZwrc9Z
	0Fw20aphUjUJ1zvtB+cYohaglaKcJrgXRA446TNpO5IS6ubdAoxb9+QpiaAw9Ko4H1mrDFu/sN1
	HlqBszC8Jt1cVQXTK+BMLqYJhXW1rd7zveDyb1BaYa4xgm8Flwigu4HL18xdCRFMgI2xj74o/VP
	P0WWY0tjS4zGEmHhWe1HGLxGbng6PIIwRc2FeXs85rttLc1EhjfaE81PB42RGxg==
X-Received: by 2002:a17:90b:3ccf:b0:3b0:a511:fb75 with SMTP id 98e67ed59e1d1-3b5e0697bf8mr4981781a91.40.1796491044132;
        Sat, 05 Dec 2026 09:17:24 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc732b1sm9309464a91.16.2026.12.05.09.17.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:17:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/4] mm/damon/api: define DAMON_FILTER_TYPE_ACTIVE
From: Aveline Noir <jm5905938@gmail.com>
Date: Sun, 06 Dec 2026 04:14:38 +1100
Message-Id: <179649087800.104713.8569677960283294637.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Jonathan Corbet <corbet@lwn.net>, damon@lists.linux.dev, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261113051711.89274-2-sj@kernel.org>
References: <20261113051711.89274-1-sj@kernel.org>
 <20261113051711.89274-2-sj@kernel.org>
X-Mailer: b4 0.16.0
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: AA8E9100012
X-Stat-Signature: jjd5ghn1kpo78ghxcswqfe4ysexmss9k
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796491045-36537
X-HE-Meta: U2FsdGVkX19neJKuyxzdxQn5I98ESg+v5tVDLAbUmUThwBYaOzV/VvN5y1AChEi1I+wvBEFy+9zq+suNATGR0U0QQk+fPErTfgqT/zOzWrTbKf2GuKOc/1F/qcR2bCDYy6O86X57PBOm5i/mCjWwbeKqZ5+LdfqohotMKRQsALLT/hBGXJ++CSugIzMEl91StEZA74+nnKkQlWGRUA4RGDIpHJdWest+AGXGfDoY7aSBxugZFl9nu5BqYo89TonJWky2DzYDzvv3iDM4LLgh884t81rIaeeD/ev7pxZgvywss5vpSY4MarMk0OE+UASQ4a2umRUiKNv3UIa92I1m7z0NFScdgAJrtzWHnGVVoKjuC5MMu/iCsuLQhSivgbal3DG1Psi0ZT9Ln5PC5VvATTxstiFOQDg/g5v6NtpTDfXofdocTeyh1hAdLQ0KiJE0HfYieSQlQc/pcBMYbZcHgnaycDtJVw4By8Ch9IKsiSr1gLHNm8S03ukzKJIQzRlV+U4CPum30fQlf6FVUHs+oTayjleKVCTRKOznzYUWEgcf6ZAkI7Ad8DrqKUcuX3Ki45vCivkDU3Xzh+CiENRBUopXZ6lXGx/6j1Cdwn+HYP9Jogx6BDbNn1LqsxS9wOF2PnlZ15sxoON0MSziVhPuPQcGk7bpuYseZJr+Ri4MOdcAMGQYON9pTLaf4T2dK5sBIugqNx+9rnRUS/TLnyzuXcqdb2h9ydC7aAjh2cFrGXfwCW10oeLAIQIjjN2OT6PeDJkeOXlPhMzCQ8qR7zM4dxpaky3B/3AQWG1q0EiQ/Q8tB6EfdmxJzRhZQosa1J77m+tSRBg7oSY6GTaYlzHWFZdKz6yfyR3I/J0iK8CHbRY151phlLUi6PJyfnHlB9eZ+oMzDZGtEqKEaHLdqzlTrgQgYzW9opX69oj5Q11FVVFvaBWNFf8YplOmjI8PAEPBwflUoxHZgsgO6U8h+9y
 KERBwZAO
 GMD7BJa7r9R0Cy+fETWs9uMAOqlhGXIO2TDHzQn0HoCv2VMN1hNN7ZEnTo91H1T4VFWQFlaK9RuWTO0wmCGNYT/izgtW5rn3n1EpsU6K0L/9OpF8IIOL89FFdPuRSyWz+YhIpirqtIGJM/IL9r3PfyvpNiuUxjNnmjT1wpJdfOmhqERIBzUAuaMbgBITycVw0Ubzh5/qfdX7hj7jFZ/J8vivC/DkL/+BjAJzwji3VnTkTq8aRlZDoz4KZfXk8QujPKDqfsfflOGWiLr5BFBnJA8b7ok+coWkMWSlIK128rjHGWTgaynGMLGDX7j5ddvCLi7e1Wsbqd/n+9/N1DMr9SnOjypRLdTbY2njKyQvRxcujj3PL8UwFiaQlQktav5Z+lZixbdAL/jdkfVzA7rY/K7gSIXcFBKUGivOyjLleed9DSV9BgUfDjrJL65m0XsL9WRkxtGmAj0pZ+Y5cSnvJZ9+srjGL8WYCWl8res5aqvPx4kPeqrcKQsKuuijAHkbDQw7UppY0agnloO8ztLzbKYZ/nX8m0hOLV8kgdcWPs7pZIzj/4zZ9J+RcpPEbucKg5zWIt+meeSKsSNPThu7RgztS6eT0RXsQ9vg8IOpyUw+ayPxNsfl+grdO1LLqXOwpaGmDyWBd8kbcyRESsoBRn8yEor0lU2hwR5Vl97ekJ/pKZLs2d4juemobbgeHpZokyldkSEIRqG2aFbFFO/VNHnWPoj9LgtVX8kDYKZlyxbygn4eqm2+JWjUxFSGnK6qgY+Pb
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi SJ,

On Thu, 12 Nov 2026 21:17:07 -0800 SJ Park wrote:

> It has no additional arguments and therefore no additional change in
> the core layer is needed.

LGTM, thanks.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir

