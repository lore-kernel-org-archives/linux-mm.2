Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 78413606A334
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 08:22:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nwMsEG1y
Received: by kanga.kvack.org (Postfix)
	id 3050F6B05B2; Mon, 21 Dec 2026 03:22:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2BB776B05B3; Mon, 21 Dec 2026 03:22:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1A38B6B05B4; Mon, 21 Dec 2026 03:22:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E3E066B05B2
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 03:22:46 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 5C4E941457
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 08:22:46 +0000 (UTC)
X-FDA: 85567299132.15.4EAE238
Received: from mail-oa2-f11.google.com (mail-oa2-f11.google.com [74.125.231.75])
	by imf08.hostedemail.com (Postfix) with ESMTP id 577EB160004
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 08:22:44 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=nwMsEG1y;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf08.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.231.75 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797841364;
	b=iMJI5YhjuN8OKNaQVeh5oSGAyUvyO2Xisu3f2UPyB4iLlzoQlscVO58/hfrX45t6v9/HuO
	IMlWBVsIQKYkBN6gYLLsbbXeSwd6ZoRxBbp1P2rqa6WgvFXGLH+UFXNjL89QuUvKKNpb43
	Dz8a7YfYOUcGggMalXvkAHIuunO8h64=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797841364;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tQHX+DTRbfgyMqpnHz8XAlb4lvVMQS+yrYcimb/6sOo=;
	b=gNhnkwIITbQn3uqCwkBoov5vF/tNXV9EGD07a3m1sRnAxGovnChV3APGijPaFVXhnFlXTf
	VeNzL7gKLwBschdau3YKYkGAOUVG3Son1zwzh566syNReH1id1H+/skNSgS8iMx94f9Cbl
	UWTfgb3XGJUwfkT1rFBBklAEkumEUyI=
ARC-Authentication-Results: i=2;
	imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=nwMsEG1y;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf08.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.231.75 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-oa2-f11.google.com with SMTP id 586e51a60fabf-50b8c73eb35so1639335fac.0
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 00:22:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797841363; cv=none;
        d=google.com; s=arc-20260327;
        b=Co/RUFTVpNl8qIDz9Ug7TF3K4nK1/RuzTL3YxZmwxhG937YokIi+Z+fT7KQR8qeJkt
         pO/ovSADQLrHYvmhPVZ5NyAize34Ak9l/yd5twJSvGsaAGhoyKFVvFVJTKZlP+e32RhL
         TjFnmWvOwCyCSMqjy1y2bzyZo8ztHplcTIjuE6BkoaD2/p9kYO16XLoVZKbz2jdqyqyP
         rH5owtSyWmpB/Be2eOq1Sk7TooQrZNg30SwVf0226DYS+676eFvCbWR86N1hG2h734yw
         Pc27JkoVOhVpxJeuXY8DK0LYbNsTMaovihUf3K9INMzVRRODlsIyDEJOJsUBazNPq0Wi
         2HtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tQHX+DTRbfgyMqpnHz8XAlb4lvVMQS+yrYcimb/6sOo=;
        fh=dVm975ltitWCOGwDlw+tAsnK98zUYdUZlRQP5OFavOM=;
        b=s7kUvrM5S/PYBjqHxsnMr++KGH6dl8mV3Fs+6omVdovv0hT8QXA76saduz273Uf8NH
         /9xUWip3HENjERtCTHYzYAeQr06lJ4UFODd5WCtClY8CLNygsPw5LAc8IxlzaTTt903G
         fN401gyj9PHHbHfPir5bm1IHOoDYYXwAcdleiASVYZWo451Ch9ROujMDS3hbYj+DpUr4
         hrNkDtK1Joqq4QnxdX1Rhno2nwV3Aw+PN7498MWqHQ2s6qHid71tPdDYOKm9gLyuHUX8
         xsHU9s89KXUAH/zPXQRULAySe1C34/HPDyRIV77tswv8fJ+H8xoKyniyWwcT9UMZp0qj
         n/PQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797841363; x=1798446163; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tQHX+DTRbfgyMqpnHz8XAlb4lvVMQS+yrYcimb/6sOo=;
        b=nwMsEG1yl1h5LYE9D5qU6cZo6La4q9f8GfltUu0XlWJklmQcO4d+UX6jLSnx1X45HB
         CJbQrZykhPhuTQj6NSGT6vqV2VMGF3v4p7yHTYoJ0dZnzh4bjVfzjKHTw1N3flVXooQF
         s3fijuOiSYsdJlEl9sfQjAe2wYezH+bOEGY75b4KvClUtMCFxc2z3Both81ehcuAOca+
         L2qxNgriMXITeKX6WhT0aRXTjLIkheviiujTzzCKSL8stAOotZt/nEikDxp6GcYkmcxu
         0xWvWHMlZPpXI3YkM6KCeLGGfu7itk4jMteP7Jc6aTze4x89HhlMzQfM9zVH05P2H5p8
         hWmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797841363; x=1798446163;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tQHX+DTRbfgyMqpnHz8XAlb4lvVMQS+yrYcimb/6sOo=;
        b=qYbak3fdUfd5EDaKo776KibinyJOJpoyaH7JK9fITaN3b6VOaoh7djHL/iSFOKwKIM
         3l6jvbJZcGiL8ZOtIaMYlWf8O7CsIVtFlZb8shdaqJA8uanT+TPfA50pdDsj69bCPcM/
         baotmKR5ptd7yXUOhWD33vIc9ZqVNwkAICzYwGDnzKTU6uTgi9obX7TtxGgsPHiEowtP
         LGmhj0eFAwa3ro5ezKV2I49z3mDO+HnnYsUJUN7YgEFu1x44RW7VMW8d1rMKtbeo6fkK
         frHha9SA/nli/lnxwXQeOdxw6R/kbSVspbSU2681vEPJmKQl44HcawRl4k2JwiT+UE7I
         UslA==
X-Forwarded-Encrypted: i=1; AL+hErFEaT9YqT6V3Fb7VY0oX/kGJpjUkddNVdgkda1TGH7MRXb07pNKRH8HOWuofoxBj4O3NwwdMVXyxw==@kvack.org
X-Gm-Message-State: AB4q+uFN1EuxAAEXOkgQpkDK/dM9ebLWUIVe2JTwTwu/k0Elv/vsFp9V
	hbYn7pHrU0RKhyxZuf58x7qAMEjcrdvBseG8lSsu61IPjZTsHmvnVMVt+pMpeE8pXeJhcanbGsl
	CyrMXNOKqnECWSdBefUOCyOs7KNYXVIE=
X-Gm-Gg: AZFdTZcL6oV2swXkpG1CbOQL2XwI+mC74Cti/xnf1jkI9sf+NlDXyK+d6mF6xzII1Qz
	s5HvQG8C751iet2uhcxe7nRLmJ4rVORCsVTMiKLXp0k+Q58cI2qh++JBsE/VXnpXsGKHFXPuEYP
	/NWTGv10iIa4PTjgsbSXqrJ2MSDnXWXR2N2qn653NNNeChk0uQqxRFLxhrT5vZKFK+hzIx43sEu
	zPq49G6Q2uJhvcjs40cDgor3VhROfWwmeoN2giYUOqHxL6L5rkYi5MqGCoYY3Wjx6NqeJn5J3U3
	24/6L71uM9G3BbUF0e9kVcFXBzUiyANhqcp3+54n2m8l8OhCKil4tx0/+kK0nIB5XFI4NUNlX6N
	Hh6Pz4ZqdE/XgwCNyj9G/rC6FFv6HyZpBJ7tWvEdOa864cpdleZpIZP1lJX2gkYeIafj4l9WWF7
	B0U5DcDoJbUwt57fHyFme1zG0+nEnOYgF6LalREJPgdE+HZUW8/Q==
X-Received: by 2002:a05:6808:3a16:b0:587:ee90:1977 with SMTP id
 5614622812f47-587ee901d39mr1339190b6e.39.1797841363071; Mon, 21 Dec 2026
 00:22:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAPPqa9=kRy7uJhAeMC+3G23nPgEfaf1+Fr4xEip=fh0bQffhUA@mail.gmail.com>
 <20261217050948.160703-1-sj@kernel.org> <CAPPqa9=dxMs-v82Ywu2aM_HOV6Ji+RH+OB4V69TH5r7BTz+T2w@mail.gmail.com>
 <179761627632.1326392.17995499648514288394.b4-reply@b4> <CAPPqa9k+wxWtRhxaz-nVcLzVpNX7ZaRFN=24FSTuH2U5sSGNKA@mail.gmail.com>
In-Reply-To: <CAPPqa9k+wxWtRhxaz-nVcLzVpNX7ZaRFN=24FSTuH2U5sSGNKA@mail.gmail.com>
From: Aveline Noir <jm5905938@gmail.com>
Date: Mon, 21 Dec 2026 19:22:31 +1100
X-Gm-Features: Aa3M54rQ9iipXnaVrty1sw6dK7qoFrfS8vJBbrQUa1_VsySrqGMkxhVCZfAzwK0
Message-ID: <CANOyQmGh=GyP6mVcXMr_VWyeDM62a7X+j8QWYrQYWh9hFAG_uA@mail.gmail.com>
Subject: Re: [BUG] sched/numa: GPF in task_numa_group after disabling memory tiering
To: samera liu <liusamera@gmail.com>
Cc: damon@lists.linux.dev, david@kernel.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, mgorman@suse.de, peterz@infradead.org, 
	SJ Park <sj@kernel.org>, ying.huang@linux.alibaba.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: pqibuxkiupzifhmgnaebgdfa4c6c5jtm
X-Rspamd-Queue-Id: 577EB160004
X-HE-Tag: 1797841364-213715
X-HE-Meta: U2FsdGVkX19pD6Y+OSeG8dLI1pA1me6MPwLXJ3dTd+y4oCY2Yo3VVjCMQswoFJwgmt8U7wrVAFuKZfq108zdMZhs8EeTgAlxHV6q2/PUoTMU47/DggGmQfJ6Oz2S7Ms6CGZIbPgVA/IwxfiLDs+Z7mkldn/5DGEMHF84qW+aq7tNgG+RuE8fbXNXIw7IR1A4Mw/1tflrGcUHKP0qKFBjHH7L5XOEpbNY3HraeBTBqlCicchYiATKEWNXqYIGGJvhnU0neIfBuHrniTZA2aoXNS9qPZDDZAyJ1XBtivvqBz6YFUwGaum3u3LeNLbZ91NHerd1FtEjeD+G4vbL2QQKmgdIuCbk41Ge/Re1rUdhhB4kzvLDoBHitREl7hpH3X2DsZM0g7wcDYXe6B+agySPcr5mYAk++IGL4GyqYsLSWOAJM2GXqsIXj45fTr1CIcNEDlf6me0BaG8udFJKkcn/J8v4hU3zmcV0slh4HhPq1cuvCUuqjifj1Juvs4uSTzf1Bma73IyO5eIx+kL+wsZ8CdTRPeRVT81hAS5W/buSK4TiyDw/BLjqEELzRU0JueWhwWSj0A2KKkM+WtowCNubf3V4hi+amo+d3wPRdliWpcck5m65yjkriQ1kNfAsmKptYQTO/YBVLFsd8CYmXGXHsoY4FXBOjng7tyXWJ7krUT7M8F/3olNRrlzHaTxXOCu/mH6LiWhv3+nd+E6GNKtzNdJNH5gqAsXNWiI/hE8GoszI/BMN2VQRrJbdrnTbiu4limQgg0gvIowUdFLewqhXwsaFJLJUqSFT21d9iNNhLTIfyKKhMTxf9fsC2wMfXS10msJeSGbzuZ6zkRWQ8ooU7Am4vQmNDb2uX+7fzPqiX5VdA/RwaG+Y5ohusOFgA66OFVv6fvJ2CD2XxfAGSfqpgJIovYUH/S9BsTOpUwdfuE7toMexA3Id+eAbr3wwAmzc3MqGjF7yk+jYCPQCjT8
 tGmMqNaV
 ubHTJhPCwpYQ6WFjO0zjsBV6ahj1IgbeAiq9zOrHRpqPo7XEi9Lz7z3LkHZWLDwsVPyVnw7eb7NkX+yaP5L0WXVERYF8uN6ugqPKe34YON6/X7ICFMQEf02mvhBPE0sREAgKukXo+ta3jlg8DD4tBCnOWEkNB0Jp1CJxK77E3J1uCvtMGmP/EGEuw0OYOITHXgPrVfoKy3KKCE9+YwPL9c4pra50c45UbnTv3UIBwDL4fnoPoXqX7MtiNV7UdlqIn3LysQ9ICG+xyveIzZpa4/75gH+L6wR/7cWZH1zKNPjQxiwQLV4JvzHtuyYM/1ScvSbenSNnCgCUXq+7pjBz+dc8dAijrqEkd5hdiKe8Unjp1wbLooGonhIZlfL74pYxV5eT+E94kwXMCWsl7b9DeTSrNAD9pV1HgmZMR65ghslLoD/ZUgQF8FcMTZu9pYuuBEpDKsjUaYq50whVwJE1+0DUiB/dVvkzvRxjowqRI11x8oKOmHc1IRmVt6hmM2Fsu7x2EY3j29yykezIzcB01mWoLdFeHZooTpZkOIUX9NI1CS85bX8uPk5ofpbRhTehDZRSQO3zwnYmrGWZFPPH9K6AA/wjuScnap0GWcYmVj8THTCFvrGbU7xnMlbruJu9tX7hvADDwSBqSKqiw1sP2tZ6e9IahR1lXXvSaYLNa9JUNd3MdDK1yTaZfwuYf9B2dfvMjlTKoy/13h8rrfrk6+vReeTNgDMoQjOlcxboUKSF1YZA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Samera

On Mon, Dec 21, 2026 at 6:51=E2=80=AFPM samera liu <liusamera@gmail.com> wr=
ote:

>   I haven't started on a patch, so please go ahead and send it. Checking
>   cpupid_valid() for top-tier nodes as well sounds right to me.
>
>   Please CC me on the patch.

Sure :)

