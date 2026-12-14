Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 98BB7606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 18:26:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NoQ6h86s
Received: by kanga.kvack.org (Postfix)
	id B1B166B05C0; Mon, 14 Dec 2026 13:26:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AF2F06B05C1; Mon, 14 Dec 2026 13:26:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A082A6B05C2; Mon, 14 Dec 2026 13:26:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 800286B05C0
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:26:18 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 143E18038F
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:26:18 +0000 (UTC)
X-FDA: 85543418436.28.66DA0CF
Received: from mail-pi2-f9.google.com (mail-pi2-f9.google.com [74.125.227.201])
	by imf20.hostedemail.com (Postfix) with ESMTP id 374441C000F
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:26:16 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=NoQ6h86s;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf20.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.201 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797272776;
	b=OC6ol14RXccy3BkjEfu/3O7BPgS7mpGBjuEFngI6YsC8wQGNDILdDepEmEhP//aQrnECFe
	TKuVyb6k/N+MCDwFQvN8/k8iR17EFg3X6+sNdBrTijKi4PxEjHHBloA5jDGBHpZ19fsy+K
	7BRtOti513JeVtxkHx7jJi7MrsD3ReI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797272776;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jb4F4BWy/xqtTPnJO+FsFo9tGTnftEQXtxdHAMswE5Q=;
	b=JKB2Wdv+VFULllKIGh222WN5jgMyWc7mfSaiU+0AQj3O5KHtLgBotM01haLbj3usadWACv
	nkh9S+hFeZtCYlb5WIyqLQQFcsAVg1fN1N9ZEGnPEC0beDERkJVuN+fH1DwlRylldsiGGa
	593MurPSrneHVsUJSvdGDbcMBeuGHws=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=NoQ6h86s;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf20.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.201 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
Received: by mail-pi2-f9.google.com with SMTP id 41be03b00d2f7-ce1b9caefc1so536184a12.1
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:26:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272775; x=1797877575; darn=kvack.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jb4F4BWy/xqtTPnJO+FsFo9tGTnftEQXtxdHAMswE5Q=;
        b=NoQ6h86shDXF0ImTrRwTXGxorDCbbs8PTwHwKRZfUpJAVAkt9TIvTCdekDjlkStSPd
         WFUnUtIFfqmtymc3poQd/E1M99k76rT0VYFHJbTC85FOXkDJ8iwuNIv0g9SE3rl7jS7m
         doJyF9vJJuhREXUEkYLzz36RflZYceMVFg1AfC/8ocs0r5UzWgCUDSYlhO1rg8y55nuk
         4MOA6ksYvGtbQ1JLHImeZqsWnOR/FyKrx8PbNNzB3tnwe5TsVNQzPJtWXICBCGeTJuFW
         cPCJFJ+aAfYpFgBD6jNNuGCh2GN3rFpjhO+o5NrcDlNU8GJTxYgyjLAVJ0+811mJ+RHA
         dKXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272775; x=1797877575;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jb4F4BWy/xqtTPnJO+FsFo9tGTnftEQXtxdHAMswE5Q=;
        b=g1qASZUq5yZy8vbpAm1wu7zMYa3igHeh+sl82wwVtvpGz8jveNS13xig23R0rBNugp
         Teta5cfL36WpNAZ9G96D44lsYqbP8DlHi5MGtIHa0qJMBgShOs/Sj2uPRDogxEa+zHS9
         YVMBuRrbjHc8mqgrvMN7sQ386VC/VasvAndOKa2bDqyBzFSyP88CQEVBC98v+JKVTr4F
         gK/34hqcJ6KP7X7Nuz3ulogzmipV3vAK6FS64AtMuiPg6R6cCIwsCiczJLIzW1YLyNSc
         gk5XXqRZre60amdIQDA04Xn/7QsWPJrli5L91y5hyBFFpXub2DiN5vKGQO3rXUjtCZd0
         Z6Fw==
X-Forwarded-Encrypted: i=1; AL+hErHxsYRZbyL39fHXZUHC60zWV2VkN1wjIRDkJU3fI9VfjYBHvMtN14cR7dcNWqoi+cTwePi2xNMQSQ==@kvack.org
X-Gm-Message-State: APuU4Z+fEj7Rd17ySeb2t3GGMAY7PaGJzid0UeEgEKTrnWqPPpI77TdE
	jK4G3vHKwgX+Ou0By5YyAwcAP/TvoEa9Sf0I1ly8n/xE7Syt5g5lVoKA
X-Gm-Gg: AZFdTZemldwpKf3Ta5DoPG7BeH0pYBSN7st3T5Lw0RdvX0D9wqRNsD1OR/cc5TJFfbw
	YaT+mTnUdWts1q9+fB7hZpCH9rynokmTkjAcKZ7N7SfxmPrJ9aSJXZw+CESlKPoJSRbe5h+CEKL
	m9lxPaDIB31/AibONvKzbyU3lbXxRSCUqvjm4aLfzN5CLA7EfE7bzb08AMmOckGG0wCf9AfD+HG
	5QurDn8NT4NIabB6+IbaK2OQRRUozXhjog0yosanIAttSAF80L1RePmsB8QOK3wagGcd0gzifRC
	rKk9OA9/HemHTgm1q/f9B8DYB9smwPsUYn969WRuL8mJCPjAQ4/3dE0T9jNCbjc5Zaw7PoV/4C7
	4fQh1fUFnKkLRH7kOZZH57Ery9bT6FGWBCulv2TBu1XQNulpujzLYeimh3ympF3Pvw7z6ZPgPHI
	pSG4vI85v93kYl0UGo4wfmDik5ZqDsr3uKAJJLZLSq+NlLN+LJDKnfQe/cX6iN9x/zR6y7rYum8
	QFBRoWRKnz1XkbV8a3y1TrKL0XUOShQCaM0tRUz2k+J0slkBEEP2flfwJXzHUg9bNUXmHOLckCA
	EsmE7kRnfHSCGO+qJyyGKYi6pscUly8leeWxVFu3WyGV3CkQ6q+oA9snMP0wmQy2AIF2LwGSHab
	FsbBaeHLrC6zWXsWL/8UwTNgCx/bWduPXNkvNSUKE12o25A1L4bBHamk+r55d8w==
X-Received: by 2002:a05:6a21:9192:b0:425:3a16:530a with SMTP id adf61e73a8af0-4253a25984dmr3035443637.60.1797272774924;
        Mon, 14 Dec 2026 10:26:14 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.26.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:26:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 4/5] mm/damon/core: fix 32-bit overflow in age
 weighted average
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:07 +1100
Message-Id: <179727156788.81.2452345418950148866.b4-reply@b4>
To: liujinlong176@163.com
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 Enze Li <enze.li@linux.dev>, linux-mm@kvack.org, 
 liujinlong <liujinlong@kylinos.cn>, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, SeongJae Park <sj@kernel.org>
In-Reply-To: <20261214081643.3788770-5-liujinlong176@163.com>
References: <20261214081643.3788770-1-liujinlong176@163.com>
 <20261214081643.3788770-5-liujinlong176@163.com>
X-Mailer: b4 0.16.0
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 374441C000F
X-Stat-Signature: wjun3g9xycasbj8oe7rfogn764ue4qqe
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797272776-438248
X-HE-Meta: U2FsdGVkX19RsJuSYs2nOVOsVdsLx2df2EUy3tL2ixHt/mYuA+sXe9Jq8ulJ7BSTB22/pewKp/tHC3meik3nAlzknGncB7ERwxCjfh9cxEUFggIw41Eh3o0irRTETifm50ds5y7d/9jFwqouVAaZI1+sYxPbcmAGp3H9ZtcGFIiy1BMo+CuWxEKcnPwPJSYobclIkA8s/QTqEkfBPvT2FEYjBtRNLyZtQrb1wurONFAskNAF3Zj66r8NTZqjwSYZTyLYmkNOdCgkG/am/Dudyj/f/mGD0FqigQaihrokfXNbuCaqXvC11BzgY8bYDvc9IIVqZ/sOYPbNAG80+GTsTHVfhIbgbWTwxBj6S9ZvrV9qHY8k6REjsxZnP33QuFu2u0605lUcxidDty/JKNHyk6qYlAhIbXlzPeiel66O2hJtGEf8ulSpYlDxCb8wZsi8UGnjGt7NxTXOLWQZToNeVg59zC2G+l/CN6VWuCfAE3V5IA15u2gdZeCMhwNNbgb/3oIWWOXDwAPurMZO2ZxW5acgVO6t9arKoosVnQ/xqL/mSrctus9X+5GZwgRHtOsUQNYaRh9aG0z36MoNeWJ9hm7tNXB1yxnfG68Uu3IfOJO96eOacafkwE7hW0NxKCo048KNPp6o3sVkdGqMROYoWZvIzP5EimJVDtmmkqwZsOt3yGFPYiiuI/0wPZnwFVOkgqLAKqYTJn5YUnW6E8Z6G8LB2/SjUyKd3rC+9smYQVm7OqEbhH5xqbJC+0IWzYi4NkNYMf+hHOrtYYKIS1Gxjp6vSk6hPo0Ol/jLmdy2JzlaBuOW7+h5oTlMzXwp6WdRXuFEuew+bLLXN/XOLdWI/F8BJJQF5kYUMdT9FMiL3bEvqmSfA3W1lTOo+IOy+CoOSEWvR4CFxirwrqpPKKhRq/iA9Aq4jaZpuc1/zUhJgwvVOKLB7PLTrgrAIT4hPKm8do8BvbKGJUFlYORHrr7
 mPNxoVfv
 Tr3Zixj08/3CBent2bPFxN3AR06novvfMJSpGl7XGuoamw5Jki+S3IKgmWz/0XJwtb7IENg73HOAZ6HhefMoPJj2LA/OIAFel35GMaSj9eIaT5yHMrpLYP99mUScB6kMfCV8YssThR4c6lgHQjHFKZM/nMphV4Z5SMOqwDEYowQpzoVZzIrAVm2Av53wnrcvkmJXOH69GuZjPOewV5pX9OUaZ4QxjRJRpwBTwXdc8OaI1bRbFnspVKQMDAzphIFIaed0tAjtOKI5mh6STx/4XgDJwGeKmifjlXbwQZVFWSg2DI5A3LtVZw+2K+Tb6h4BpEmqUFZWPJ/e0RDGWGkMXAQKDRNT49s42wkmHejWvRMdm/TVB1pzazbCBQBwDF/wVsi9I5ohkcJDmwMAPXRcL7IsHEsPyzLkhGHEJjCYIOq4OT8SYLwJi940rNUugzCqCFkf7AOxoUp4cG/IAzE2rAWQKiefT44SPc8GV6TNk1MDRv0s2ZtFBmRVO8Yt8GW2Biw23dplspcbo0Lv99WOJPzsq3arxyXnkY4qy1vkb5YOV4ZTpdzE8RG3RxnEAYaeR9UVfJ2wy/L7waJ1YiFhlAtVULNfAObL84AeRQW6iJYjs9gongwhAcBNY46Dqlzj+FpFlhZMsVQS7lpyf0xxIzP/MJlkHLIoQ+OPBZS+4QjsQ/s4xMfbVsbRmBUPshyMS28G2cysmyroHJ7ktH/15tPJRrbWW609bmxGTlcbCw9zt5cI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi liujinlong,

On Mon, 14 Dec 2026 16:16:42 +0800 liujinlong176@163.com wrote:

> Use div64_u64() with u64 intermediates for the calculation.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir

