Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 53D2D606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 18:27:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iv9BMwSc
Received: by kanga.kvack.org (Postfix)
	id 80F476B05C6; Mon, 14 Dec 2026 13:26:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7E8D76B05C7; Mon, 14 Dec 2026 13:26:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6B00D6B05C8; Mon, 14 Dec 2026 13:26:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 45BCD6B05C6
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:26:55 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id D6A87A04D4
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:26:54 +0000 (UTC)
X-FDA: 85543419948.25.AC1D534
Received: from mail-pj2-f9.google.com (mail-pj2-f9.google.com [74.125.227.137])
	by imf28.hostedemail.com (Postfix) with ESMTP id E42CBC0019
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:26:52 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=iv9BMwSc;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf28.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.137 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797272813;
	b=NFNvURdWmxQmQ+vLhJbPMQYfa5/4GLQ6AMRgPZnDGkAVoYBsNFM9EDGcMvC2BDhK9PkwpK
	GsmIQLLo1dGrlDxuWC+FLhv08OjCvYrjIc2UXexcoKvKH6DHUXw0PviEdMThx2bQFiM4HE
	GltBhTo0PCrD3chMbrmWxICWlgaOMnA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797272813;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ckjW7hYRzHawxhp02ZUNhu/Yliv08FXYBKXjXgVEusA=;
	b=pkry9nFAczkflFVpB1GDuOliVsrJNSDrysvAus0WkGQKK8QhFQHhTM8p09KDrxeR2EXMKT
	f93r84/wakLk/BK6/W/dIsXN5mMRFOtvcDQyQs4jbzrPJGzOEZdAgTnPgL0Ie4G+plkBIM
	5tWNMmTm7eJBA9gz2SyM9EYBB9x273U=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=iv9BMwSc;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf28.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.137 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
Received: by mail-pj2-f9.google.com with SMTP id d9443c01a7336-2f1ae9cd0a2so25429535ad.1
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:26:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272812; x=1797877612; darn=kvack.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ckjW7hYRzHawxhp02ZUNhu/Yliv08FXYBKXjXgVEusA=;
        b=iv9BMwSc0fCvxIe3QvXpzkhJqAWlSZl7swLArTmybLXbNkoeh224pbJHLYHDanFM43
         i+HnQgXVpq7Vrf5ZngnaunRGmwRPlT5KnPDhSLJHVfrmOz3wBLF7TCydsrLY/BL5qOKv
         Nok1pUOnO20vQXX/z0EbrO6NWG8OsYaJrcLuHthuxgxS+6FUTUFEUbJd4gDwZQEI3jDn
         kDgq+mi2opPvY3vVVqpe+SKGbNzgFxPNyJ2FgshJGinbKWAdtR5s7QQTtlEGartNRfUK
         F9qW9u6jEp6U1G7AHSCmMqE7dZRSGELcFH4/OQTMQ110/hpZ55+gMhSovlEv0ZX6LTDI
         XArw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272812; x=1797877612;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ckjW7hYRzHawxhp02ZUNhu/Yliv08FXYBKXjXgVEusA=;
        b=oayHWsP9qmM+jv7vOV6Ee3kF16Bkw7teTEfFhsq/utFlZvFFqABYLY9DGRbzbZfs3w
         boMbkMZEyX+q8Uzpk3pQ7f0TkfvRHhcbHyE5prcFOY84e7qSrzx4jxoRG6ei5vQoviFQ
         vMneBRxj3WCXmQUim0gSNtqIk5O64H3+ExojS4BxZoCPouT/wjA3WeWI9FwMROyTQyO2
         xcFoGRAMLub6k7hCULL4qQ+A/LgQJNQUhHDIF7T2wtfwlStRKoZCPZIEZFORIM3vRBZE
         t+25oy/FG3ZXGSssBDyF9RGH82bcqoU1X3EEyElpLNepfI6xwcKR/JyE2WuH3QpR5m33
         vDPw==
X-Forwarded-Encrypted: i=1; AL+hErFsuF2OdAoTkac3pJhWi6ofGsFVgPaUKp9ZaJIJPsbih/GxVkl/3qKoCCUKpFfUw+m/TlTZMDz1nA==@kvack.org
X-Gm-Message-State: APuU4Z/L/Ef+c+QnRBuwASDzV+mM13aIdhupUGQGjmrt7sNs3Wx7TY8S
	UlCwhFLp7Zwz9uKfs0mNGz+Aek1Mz1wn64Fw8OEovfcV7Iu/iBY7/XnHLcyA513Rw9qxlrEc
X-Gm-Gg: AZFdTZdMVFsFxPPCHeEPh8xj5qsjG+JhH7Gi8BdAbhZaqnjP3nQEmismo/IJ2xN/lop
	uqaJ4yFtvkTkMxzzaHD94xSNE4NgLg7/fcla5RU6Vir5/Z/5dG9FPuYqRYMeVjMAhQcSIeSmQZH
	3f7BzaWVZsEngrR/hp2OBuQ8Dz2/3cpDMebi8GE28lZDRarfg03MmxtmNezUPgZXOJcIaDH6bFL
	QTz0QZBheEHV7qIb6BkfOvZrg7pkd3uBufXW1ABfhax7+L5+0pf1QWAwo4NSycRYjuSyitUsXZP
	bHZ+n2eWCXVSz/gE/UsqORG8PCJEtAa6sHGlnBP9ST7HbCiBaizxZHt6/WyktnOgQaeeLMYM5lL
	3UCwtq1Q+SOgLNI779ni4nhrl23LqddJI6uVpbwbuf1HteHeDuml4hdOZ5stq4PxITqZLyGtN6r
	DS2OHYgGD6v5osHls0fehDDI+BxNSWxQYvarz4oyU0jxdd3OlM3xLu/elrQYqizEcJLvn/qbJRM
	l8p3sfHkRS0swNDqdh8cbwXSmKv8vHUAYR6x0wslKDTnD4EN3C3pplWBwHe0HhepGt33eoYGDhy
	nlRMBPducBoHe4RvsM4AT7qq4Fu8/KBCwuAiJnyxUcVwSCJDKUGT9gvTgBJCDzdRJ6vScfIT9rf
	rk+eZ/PU1avxkC3RMVhx1oG6ZETmzPP99LBbCSX6uH4jdytPpwlUzq8Y1lvxoDCU=
X-Received: by 2002:a05:6a21:2c04:b0:41e:f90a:16d6 with SMTP id adf61e73a8af0-42341d1b25fmr6551248637.55.1797272811496;
        Mon, 14 Dec 2026 10:26:51 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.26.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:26:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 2/2] selftests/damon: support 32-bit systems for
 access pattern age
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:08 +1100
Message-Id: <179727156873.93.13303082590960872007.b4-reply@b4>
To: Enze Li <lienze@kylinos.cn>
Cc: akpm@linux-foundation.org, damon@lists.linux.dev, 
 linux-kselftest@vger.kernel.org, linux-mm@kvack.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, shuah@kernel.org, sj@kernel.org, 
 Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261214081531.501398-3-lienze@kylinos.cn>
References: <20261214081531.501398-1-lienze@kylinos.cn>
 <20261214081531.501398-3-lienze@kylinos.cn>
X-Mailer: b4 0.16.0
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: E42CBC0019
X-Stat-Signature: f4wtdo68wc8es1157u56dkq7ui1ar1gg
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797272812-677576
X-HE-Meta: U2FsdGVkX1+p3iKYFhMMMSJDQXoEPEgv2rNOfFcqMa9MvVmDUm5NhWbLcFMohsEY+vId2HRx6L1WqGHnPGCMfsCafnHxEpTsMbWSivi6XxfarPeurobx9CK/gTMXFeixkuVt+U/w+5lJijc2o5gcKaqKtc1KG+/8n0pM1JbeGGkFQ6duiZnU+XFfbCNtxRQeAGaGR10IJgqQCdoYxnO0WGf5yHF0Bcx7AAV4uL4+8WB7AZj4+krImKIB7cjxgzwSM5zpTWZiW8pMPlTvcGL1Oe1lPuHFm877eWtr5Rr5/VE5r4Qe0lOCk7FlckPuYemrXIxHXAaRWRAfEIoEvde6F1QgZ2M/TQ8gQMdFWhE02x4EISCgsTvYW2GP8XRggDsIFuGtTvInaXp+Kim/pGz9jWsUEOo9eK+Cv+010Ogx85R4GhKhbxVaw4vx6P5tZHPA9j2zczdv1Sh6fltK+3Bd+iKz7qq6ggSHg9typYzW22o3iZaJni1bxhF1NFBUxe/qhwdGiqkBuacSp3t+8yZLsf075bCQ5R1bihyS/Bguuh5YbUAIi+rZqMkX5icYSiwTzfcm24BGvbBn972XJ+g3Jzvy7hLHCqz+R/fAU3yYsmI06FcBLum2W/SvLtZt1qiKPZue7SnO4ZOSVsT1rww7gPm1xW/wFHP4IUnv6M0VGgr3xJY50aBrDMfDUb+uBWfPJTK01+D0xLc5hRBtj3q6n98wsHkSNhMZqfA9MHdDf9ZVrLUyOcrItWf405jpc+meY85YwbkwNQmGcttGFXr1nff9H5w/qETR6rwuNy3pSmnV699rTV8G1ld9feC3/6JEJS4k3vOnUbH6S7f+bFpmFdL6zDB6wRvAzCqRVWfpGa69gsDovIht6zSmoscUphpz9oc5RyWLw+I4HEonSmG3H/VzyrM61edK/UZ6yeiPV10UA24QBTM9tZrUKb9v17B21GDmtQhxDBI6JyX6iEA
 RJXnNfW8
 +F5fAwJLb+U7Ul7Num+AZSGvzUDfWzsoMzzrDBCj3rQp9vLprnaGhQHwuHNSrFmVqgCVYxClfYlJ0ct1JwXXTkWEbC4bMChoX+/4m34iVod8wmf90+W/bapvK98caBC8nz8QLZ0CddKJ6aRcWDOeNMS2vbkbtCKe6i1O+uirpO+TtEbOr0edxyEa8az5x+jBp4dTT0se7KZIgFe76o4Mf0PMR+6rxBNoKNZ7qeTd0svKp3WRrUBJYErkPJCJLSR0qmoaj5ltMDcvymkiLwByePouPou+51/VJdeq8oSEFqDXhnCHexdwidiEthIZkFHEGBFhqpGbmqRUjL84umsdUfhOEkKJY7woV8x1dC2jGwDV2BlwmzU6FGhGhyFLfv+nci9PGXRRf/gLExOcU23rf85dIFEFF7hATMkVGmBrpcwSGMMulwG5V1TIVcJ8WdDyXa3KhDnWIOpN5ZxZEQaSP+5EjcppaGIgdQ3M3st0Tfff/XPzgkuBnSo09CZpVBy4y3Oslj3UvCyomH51Dcw9F53ecN7ms0X2wT6Hnnz8FSKp5kuPlBrQ/nL4ozNxj3ACJqw0Zn6NHK58sxzi6Pr6x+cinYu7bSOTX3O6BQlN4QM3HpRG7nOPCOnOF5bts9dZUDO+TkytfFsjZTpKnuvgnITBmhqZzp4IIghzSgto3e442YEUjzropPJfhN3zs5paMdUmtvhN9FrDwUFE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Enze,

On Mon, 14 Dec 2026 16:15:31 +0800 Enze Li wrote:

> Use _damon_sysfs.ulong_max for the age maximum, as done for the size
> maximum.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir

