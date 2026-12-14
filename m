Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B9028606A31F
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 18:25:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mtQG41KW
Received: by kanga.kvack.org (Postfix)
	id D64616B05B9; Mon, 14 Dec 2026 13:25:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D3A676B05BA; Mon, 14 Dec 2026 13:25:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C50F86B05BB; Mon, 14 Dec 2026 13:25:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 621826B05B9
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:25:29 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id EFC10804B3
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:25:28 +0000 (UTC)
X-FDA: 85543416336.19.ECF3353
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	by imf08.hostedemail.com (Postfix) with ESMTP id 19CA7160016
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:25:26 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=mtQG41KW;
	spf=pass (imf08.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.133 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797272727;
	b=Anu9bXJe6GLCH71J91Pjo7HPRfRWN9x7y8wioqEnUv0zcW5/2F6AmUrmgqPmdIF23p8CQ1
	chEkejV+wnaavUI8RHvxKjRyPwrapWXArc2z6N5zglOeLekfnsKivHfXNTrrUbcbqWcn17
	pAYEqKmyh9f5bzHbLFliOUwoGkihSPE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797272727;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xkK5wMHRUnfFfzC/P6wEl2cRs6QO/K5Y/OZ8Jsxtj4E=;
	b=Vcv5lDsg0SWtPpp3dzrz6ExQb0ZYnTbcOoGFEP64T0DD9KnY9Ki4yo9seKMI/ZLhB7nmRl
	p7xAJvzisZKvyu0/evvcEl9du81/3RDzf4uFPvra8nTnU/LHNKn6SyGtzVAlmb5BcW4xWa
	qt4oWNX+IH7Gkhe+tEGq22qHK7o28S8=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=mtQG41KW;
	spf=pass (imf08.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.133 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj2-f5.google.com with SMTP id d9443c01a7336-2f03335ec43so16828195ad.0
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:25:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272726; x=1797877526; darn=kvack.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xkK5wMHRUnfFfzC/P6wEl2cRs6QO/K5Y/OZ8Jsxtj4E=;
        b=mtQG41KWtbM/aTifWAWxfLdHKbGFxqp4cnDGoiBUqTDJQ2peUPsF90vZfpCpnt3a07
         z8V9U2LwzyZjXR/1zE4cKOAaxXpd0FhZpWypkzUzO6MfqVI3u0GmO1cqfIeeBL6ad2/O
         Nozd3CUWUNwNl36rmhzQr8TLuEKTDSSALSMl3T0RRAHzKK7J+3BriE+GjzfRdnG/q6/h
         /e7/eJbfaPTSJgSYxOY2qXlenWH5H8ncRHsM9o/07ClD3bb804ysdeUxnibhbDkSg9Nb
         hPLTrMf/o3lULnmHwzk+lR9fhQfxswvItOndL3HI8KlLcsak8yei12829IHnao/6LB+Y
         Rs6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272726; x=1797877526;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xkK5wMHRUnfFfzC/P6wEl2cRs6QO/K5Y/OZ8Jsxtj4E=;
        b=C4idorem22+Z3irDyhwJ1g0O5psSm2CiRmHoBZxdgxYsCo3k6aDO1f5Zx+9QaVl2D5
         oFAtqGsHnld8tQlNFS7KKLlIjDJDmTD2tE4EwY75eJUG1fGuGlFATc3rvshJhgo3PFVJ
         6Onr+iKhqIlMvyUSlyYirMxjP2wwYf4KEh42A95rDFejT6RSMv+WM81nOa39usFyANIC
         CGhEYZShwdg47ANpTF108IKp4fUXAa56A0s92jMNyBupoEbzUgzB+JTarTwO3fK3zV+j
         7s8VkW7QeHssIFV8pjyMnUUAL4a1AR2mvjK0Zr0GuwQlKVycVKE7CK8DzvliFp+VKQTS
         hysw==
X-Forwarded-Encrypted: i=1; AL+hErFbeNfkuBgDithoC6pL26IgvJXIgFfXLmb1qBclHfsfpCU1XGLwaa4be+XIYLKkdqAbuRYJM6Z8xg==@kvack.org
X-Gm-Message-State: APuU4Z97plbDYE8BXaQVSVauiMCOxaAx/L3v5BFJmrQrezhRmh85raN7
	g/YggczB4bhaf6+MyY0sMztjhEpfstTGva0Uc+3W8QFJn828vfA2RZrX
X-Gm-Gg: AZFdTZd/2kqJCzKwMC3p2YjvO+C77fBaa2+gi+68+3iib1U7S8dcbmyGmVd/7hy291I
	nB5Sl+HPzLBlFRwIpKJBfDq2CjgtNmP4NC23T5pUHRyR+Xgp1vmCZu5ZE1hss+C8wjDOGwX7bWw
	KbUSAsb6/IAqMBBuh97LQdkfKp7avAeIVyFa4IrV8qji176s9WIv2Tp1ncHPRDI/BwJVMJMiU0U
	BraDXumrGOKMapNURsFwnL5VI41KNojEZ6nkTDt9ad/NUzo3NvFFn7JWoHlP3FfCRKdPHyqQqBw
	kmr1njAliC8sXdmHVpErRTmO83U0T2pcpTrLj5P1e41HdopbzSPuuqRjO1yvyrJDRL9eEPpwuMc
	0MdQdrEoJG5/vEy3Vz9x+1fbRJzwfLcUDQ0Wd8oQTJM44FiLrwQOFPZ3/hiLinKN8kF1qjNknEP
	9ch+m4jHgsx+eW5NLH/3mXmrvv8LdGx8tzKcp1PDiOUuyuQXYMlFLxxYM7iNXDuPTG6myY0HNCm
	TB1MJ4M6OCKwnEqa2KYwnvn4Ehk1FrLzI8qyjkCOL+/hgBMub3TET3ZeBJG9tbV/4JdKEKWZckd
	ySNqOXnzrvEPH6TCLTYXQnWeAA+xSBnyQmwNlK9yTnECdKtZR/XsSzEmBscHCGE7lXGWuBbIz9h
	jkHMHkACjwlS/bDn8/Ew5SFJi3OwImNNZ6O4d/L+oApGvKxt1R24NIgIPKJFOyQ==
X-Received: by 2002:a05:6a21:2d98:b0:3f9:9114:8048 with SMTP id adf61e73a8af0-42341815de5mr6873212637.43.1797272725864;
        Mon, 14 Dec 2026 10:25:25 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.25.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:25:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [RFC PATCH v2 34/43] mm/damon/lru_sort: Initialise the stub
 access pattern at boot
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:06 +1100
Message-Id: <179727156668.65.8932680672245043091.b4-reply@b4>
To: Eric Curtin <ericcurtin17@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Alexandre Ghiti <alex@ghiti.fr>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Ard Biesheuvel <ardb@kernel.org>, 
 bpf@vger.kernel.org, Catalin Marinas <catalin.marinas@arm.com>, 
 damon@lists.linux.dev, "David Hildenbrand (Arm)" <david@kernel.org>, 
 Eric Curtin <eric.curtin@docker.com>, 
 Greg Marsden <greg.marsden@oracle.com>, Guo Ren <guoren@kernel.org>, 
 Ivan Ivanov <ivan.ivanov@suse.com>, Kalesh Singh <kaleshsingh@google.com>, 
 linux-arm-kernel@lists.infradead.org, linux-csky@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 linux-riscv@lists.infradead.org, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Marc Zyngier <maz@kernel.org>, 
 Miroslav Benes <mbenes@suse.cz>, Matthias Brugger <mbrugger@suse.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>, 
 Ryan Roberts <ryan.roberts@arm.com>, SJ Park <sj@kernel.org>, 
 Vlastimil Babka <vbabka@suse.cz>, Will Deacon <will@kernel.org>
In-Reply-To: <20261201015240.1017259-35-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
 <20261201015240.1017259-35-ericcurtin17@gmail.com>
X-Mailer: b4 0.16.0
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 19CA7160016
X-Stat-Signature: f4jqhyt8sdihsubfb54mqcx75jnz1t6w
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797272726-638941
X-HE-Meta: U2FsdGVkX18I46pbnyS9e4dpkDNFIl9jsMvvVW+OfOEgocxQ9KnCl5HNx7mXT0+GnTuPdkUaSZEHXPJ+HujnsUDEC340A6x0CLy5VADEjvDE/BYuSzZIAVmg6ygyWCII8CpUxtsS3FVsBlQcRY4YbObq6ewEI2fF80Vmew57XgCWeyN8wQopAhyBPmpwzdhoAKC+5DJFNthOAXpju9rvoht4tPSOsfBPk6oSRpQRqoGUl5v+y4U3VaCQ/0BLF2BL9dUvvot4YfAGqe4v/cr7dShpMSWRijdwWhHUM31e/H7JRO50nfPSIyxEH/TzILdIxeCEbKeuqCpmBK9VJk1i8DdoZq0zs2cFaNDQBtEBQSpu1+w+ovpgoXP9w2A2rTu0pbI8/VhJwcT9ijB988BL8FkyuOkftRIlMp6rzE5RsKVDvgb18Pnqxha3A/U8JOgmoeJN+zUYvhFcvpTz98u5mTK+1KbIu05MbGJd6YjU6IgLvMw5YZKEJpV3O4kIbwFZJRus8R4G9iYzifMK3UOJaEfybUM9dSCfilzx6IADC7uGSulRlBAfedMXnfXwZ61aZ6w7grPmNreccxPucg6Ag+gKczcUvGvhD80Y//w8uR2v+upi9Z9mv11W9LBcyYypaTarKRf2DgK73XLVzMngdbnaDRRVDWwJ1nB4tyHspg98MqM/8mL82P86s5nzvzlsjfskpOT/DoeJIVi6hO5KLhH3Ajg9UL3mjU08yVDPc0U+go40HIhubqRSOZzQpEt4pZRlRojcwC+YDx8hCsTUmRzZB0IKwcSeyeCaTgQ7b2tq7VGQzS9gusLHO8eKv+BvWJpZUYA/BjyjvfUf4+KkBduRFLm3pqB6UWA+lP+4a9MJSNkfDWifZqa7zD/a4X+LNBtsxkSnnHQ9xdhshg+/BHrrNU4UUx4s3ryKQDFUrNulSIFTJswedXVNd7aFi6/kj1+Yz8kLnnFtt0cqjcu
 OQRakg1j
 ++CKQ9zv9c8epB6q4SScE9sn3qww+2v5gmo3SgEsQnba1VHrnDeaGSXjmp1/I/qZNP13VUTtw1tOJBKUlhpoVAoL6vgzCH5Nf8MDRLq55UFrnwRInDY662ldICNkNp0TbM7livQ/tPmSk3TZkLHq4klUrhTb7A8zKsVNgRGh1H6XFVHNOJY8NJY6FtTnzS7qRCXKRSAaaYBKS0Dqq2KdKgyDHF0karuKX3uP4yg5C+EaKmlvomENyJrrIFr1wlUvhwfByO28bBqxxBDDRKf8wf7VUA+dX0z6Ogs6ppUii2kQnCcHUfutQsWXuQR8wRu3wNDpk4gRAJ4MvFF+GTrR+NVQlbIISQJBAEKMrK7YWkc9sX2qfQBeoO5WGRUSZRmvSm9LPLUsBL4A8WrbOIvYtdE7qzRihj7NARe7WpfSSB01e9b4io6YuueGE9B1XIzeRaRaWMGTk/EhdIFu05aHKZAKi63qWRbuJgbI+KjLDp2CEFE669EscFshRPek2WiANRlhWnSBo0xJwA4iJDEG9PYLjszt59g7sMuqtrI2eHkZ9HnAR+Hxo1sb4SAJKKnZsUDeDVcSvUudpflfgxYuDeee+sU24jPEZx4JMnI732DNij1DMYkQx/IrmL3QGATY7guZ4UlDpY2zEsoY2RAFzNlYSCX3UoxBUYU78/2nhm2P699G7s4OlFsXfIRp6IAlBLwy8XEQgU+G6pJvbNQz+Bvp7z4zWfIHJ4KXkPaolMUhzxmY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Eric and Ryan,

On Tue, 01 Dec 2026 01:52:06 +0000 Eric Curtin wrote:

> Define the pattern with DEFINE_GLOBAL_PAGE_SIZE_VAR(), which keeps the
> plain initialiser for a fixed page size and otherwise fills it in once
> the page size is known at boot.

The DAMON change looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir

