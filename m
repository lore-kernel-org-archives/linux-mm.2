Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CADAD606A31D
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 16:43:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xYyWnkUC
Received: by kanga.kvack.org (Postfix)
	id 77AA46B00EF; Sat, 12 Dec 2026 11:43:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 72ABA6B05B9; Sat, 12 Dec 2026 11:43:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 61FC96B05BA; Sat, 12 Dec 2026 11:43:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 1FE356B00EF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:43:49 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 56F09A0D6D
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 16:43:43 +0000 (UTC)
X-FDA: 85535902326.22.5780FA3
Received: from mail-vs1-f43.google.com (mail-vs1-f43.google.com [209.85.217.43])
	by imf19.hostedemail.com (Postfix) with ESMTP id 896DA1A000D
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 16:43:41 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=xYyWnkUC;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf19.hostedemail.com: domain of alexei.starovoitov@gmail.com designates 209.85.217.43 as permitted sender) smtp.mailfrom=alexei.starovoitov@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797093821;
	b=fwCpfzierwn0UHEdikojN29rQE4LtZnvv2DDUv2olkJZ7Iv8rhPOkDWDIGunaaF7C9WSRn
	Ds4/WUPdgCyFw9ym0hKE/Fy2d6olI5MJd9HwgL6Pqz00R6unoEY6D5oOS7RtnLNs/tvWNE
	vmjpadkYqtrUFrHSP1qzZT1UeJr9Kyo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797093821;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=k9m88bdu2r1XHcv7cdOT8H1J2Af1Ovyu/a+mnQdyn/I=;
	b=pmcg8FXpoLwkjjjoYAqA5EONSuSl8TQZKmhqfsSK5RMP3oCusAIF5gGFprS9NpKwfFy8Ig
	ravj31DzzDFhLyc6VIgFy/Ok3SjwBRYRFlUfpjsOAN42ZtmjT3nK+lgUNhxsllgEirfAea
	OAOMsMwB0fSPYKWS3VFvnDqhe4qHwns=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=xYyWnkUC;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf19.hostedemail.com: domain of alexei.starovoitov@gmail.com designates 209.85.217.43 as permitted sender) smtp.mailfrom=alexei.starovoitov@gmail.com
Received: by mail-vs1-f43.google.com with SMTP id ada2fe7eead31-7d2b25786d9so1083698137.0
        for <linux-mm@kvack.org>; Sat, 12 Dec 2026 08:43:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797093821; x=1797698621; darn=kvack.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k9m88bdu2r1XHcv7cdOT8H1J2Af1Ovyu/a+mnQdyn/I=;
        b=xYyWnkUCQzBwFe7xNCDulLUgmCtlFjYonyX/48V8FrBLvzOSZxsGzxDgbihjNyJmex
         lGjAMctDdZAyy3yucl0i8sveS4g2+D4MXcrEsqyY079atD7Tm9oKN+PBBks5xNNi1HA+
         CnR3pt27378Tsy64YkmjBO/WnzdFAo8914czd8TvgHk3FSSdO/1YcXpckAMoDOYnTB/h
         TIJi79kH3AT/TEh9NpR1J+2eDYcrDpKBoyUx+4JJCNDkm2ljG+DzVJzj7AFkzcBWhbQy
         j9TBAobwS+l/fvXMzReSIXZ7/QGc1Bhf+eAVLCWq2/mDAwJgb7OHalt0ZCExXDC4u1hx
         Q2vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797093821; x=1797698621;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k9m88bdu2r1XHcv7cdOT8H1J2Af1Ovyu/a+mnQdyn/I=;
        b=lbrSVp8JxgqdmEnja6DAlbCKBAfWBNJ98fOj8zKUaY3TL83gsmmHWkYYb+nGo1dXst
         tReDiUSNO0aQF/4mxILUlyuKZ2vKtYy5BcsViv1JR4QOCdKpbNvtRo0450Tw/iK3DrLy
         oLxF/+Uk9argX3A7lZXYVY1+b9tvypFQAhEj2DITPa4vZsn2deorW5BnKgGYO8zzaKya
         f5K0Hj76skPyukUntAN+94M6qfaXB2fmyaOOdc/gXD7fMcAZVGbZlV5htUMsRnTy+ZS5
         D+I99dd9rZlOmP4EpIzw7+yWvKQmyVhBfReijvh+FRhF/ULI1iQruI3cRqRxSpAnUwQZ
         q79g==
X-Gm-Message-State: AB4q+uH9hlO1NNqBXYyARljTgGljxhbxn5X3gl8bXe8eCAAs6A19J77n
	P2ZSxV8pXC7lXbfMPN1CtN1U9QrWPds79PKrGMrd4JcFAb0jPVTMfCR+C1/Ptw==
X-Gm-Gg: AZFdTZc5iTBGXmsb9p7RZFkkh7uIkOWiiJWIKyMxfKaWXdjnTaGUToKwtbfOyJdASQd
	2ZLmhkYwKwWFz7D0a5uuImPjAkX4QeYFNfS5LFzoiySG6kYqP/r03iKBoKjy4JFXGvxMrv+EPYT
	kX2uUgNcJGGGIQViWXt1j3hVAUEnFKH4wO04m90o1XYxstcaGls52YbW56Bkbx1HQD9TqBtUzGN
	IdB5gW1BIL1QJApiKqoR5pf4/QhXZTRtcBo1guHRS9XfXHWLuZU1Ca3jKfenrXVwAicLVhGb9h6
	v5ZKtGmyiBfziD8OmIGcWxZkAGOlDwlhPHDf5+iSWlq+ADNUok5agMzWa3AihMVQPOy5CU1t2Jg
	9H5emXqJ10hxnZzidr/97kny3cjf7BxPh8G1rPHjTnscKHC1c4msNrrEBQwGrb4eJRBkaXU+SN8
	o8Cc/LB3WjXYIqDj0RETqGe+GbzLXSVaqQHA2pf5ztNtir7zNi1tyMGXO3yJGAMJeDfZDM/4DUy
	K9GsKjjmzfQLEbLyDQZABZU/Lv6GBuLZrEMXAl8KspwWOtD/iGxxDqDQgDipABme9v+k7I/Wxiv
	OqKmpEu+jmZkojSjjRyozChEHP/mDEBtGlr146LrDNP8DphiEcY6F/x0ViNdWnzjDg8uc2zMN+H
	n8iC8gzSexuIRFlwMSNQlqd5ep2gwlqFiQw==
X-Received: by 2002:a05:6102:4485:b0:7db:12b3:1ec1 with SMTP id ada2fe7eead31-7db8e14511bmr1375168137.16.1797093820439;
        Sat, 12 Dec 2026 08:43:40 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a147993d8esm358239241.5.2026.12.12.08.43.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 08:43:39 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sat, 12 Dec 2026 08:43:37 -0800
Message-Id: <DNIWLAOJNZ58.2JUA8Q6WI2WKF@gmail.com>
Cc: <linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>,
 <stable@vger.kernel.org>
Subject: Re: [PATCH] mm/slab: always queue irq_work in defer_free() and
 defer_kfree_rcu()
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: <pavee.zheng@gmail.com>, "Pavee Zheng via B4 Relay"
 <devnull+pavee.zheng.gmail.com@kernel.org>, "Vlastimil Babka"
 <vbabka@kernel.org>, "Harry Yoo" <harry@kernel.org>, "Hao Li"
 <hao.li@linux.dev>, "Christoph Lameter" <cl@gentwo.org>, "David Rientjes"
 <rientjes@google.com>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Andrew
 Morton" <akpm@linux-foundation.org>
In-Reply-To: <20261212-patch-fix-mm3-slub-defer-free-irqwork-v1-1-2ee9185b0454@gmail.com>
References: <20261212-patch-fix-mm3-slub-defer-free-irqwork-v1-1-2ee9185b0454@gmail.com>
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Stat-Signature: ncwi394srokt15am1phqum5yrkxwpjgh
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 896DA1A000D
X-HE-Tag: 1797093821-449104
X-HE-Meta: U2FsdGVkX1/HalNhRFn2CnmpWsBrlCfg9072PBeo1mp1FA+2ppy1CbVFx78VhPcxvHDSdhzvaiLZC7WYtzXSIB6X9Kb+cOFgQNwaEMXeaO+mQlV+GgPijW2fdZAujTHp0piTpV8MFRKRxHlL/hUZv5b1Idh8rqLkBzM40J/bCqjT8jNi5U1wo4v6l5s6xfTRulwgo6GHrsmg9hFZ3g3yygZgFWG6bn8xF5PL7jLHDtKebz9PhpaYKn91EJrf5AiUJ9Hnn86CZo4y6syThD615eW2JxhCc69/4/oT/bBmRY3xGCYrPZ/3no1pDUGXusjflqKWbiI/EtkNFFdSW+hnqVazF8tVlDIhbtIbw58GBB55WWPM//OtYjJXGX7+wHEAAeHgq7DExGe+WuapOd9QdtdyRO/JThyuLEZprtoI5GzNEUXy0gADqaXHErD+nO553gQ9ebDu8Ys/gWcdBuT14a+vIfp4lR8aouHhzycHcvGA+3QNPT6DgWLwSNnnZKYC7fe/FrT0ZFhhG3hgXJMgixzbrLTxJ8bOappHYxg3x1xrykHAj1HQdAhtkEnaLuNX4nnEfg/7WlaVyyEa7ZQj/seQKf+eY5ObSZvXkawbDBT9Uij74LxUyByqSni/45+kZK0PrEEzWhA+/qtgcAHy9x+6KheSLvLvUg8UoRSBdZjzu2qR865n3mzd0ppBYvHy66wgW69K3Z5dV0ShGMsB13ggxDpNkTQRnHFU9JuXjz60WMY5Y6q2bu773X1TpulUaHjQsXx/qHw4lpQkS6sUhpzxtsfy7eG4qr02q6ihjwEJz1oSvlcFCkj3uYRy+7kc8Uegc99pVOX65ET8SenBOaZkRJHs3h+ZIjcSc6qpofLymoKDl6ArkAC5WV1bJNFScLSHTFqD/JxHufLcl5VXl6oPN5bG2brIfZ02GTheOQNPZxDF9q/zcbb4oTTswZAuW2b+vtUBc2GGtGgAZqv
 UrCqkVpB
 cmQxNrYy/Qsf9M924MklgZQ2nbFmX7cjJdu08U0Tvh85NHYvBbtKCydLA6LDQbMN2wlQQn8rqkKY5UWVJqI+dcryxUJStLBM0XKPGJ1vMy34894iUH8v4K3g7xuN75tzg2X1cZHB5WONwosvlm8IQcY2hTW2AEPpnePn/sVjc9kSxU/JUlsxvUm5RMNohEn9XDbWOp4WCyMLhbIpIu9dl8TwWw83GzYyVSpOJjInRnnYUIN1UO86scG6obHynRCvr1VAwZ7GTU7o/GpQBmXUTxqBBq91E7pfUVMeh9YZWf7kl3t525LR94kj1CTJaxLT+FUS9+hEqMl89mfzgzs0zaBFwH0Ca62DgbJCzMCNmNpPv3mVWga3hTDahynnskdLp5EI5CmKpwpe6X5As/AQ9wM2RiRqa4tOcICESP2KxPtNP/meReJlrC5vudCpp3rZ74YodXHc4GjBUX87RFiBty2OjlLXOtyaM0EjOCO4suFSRrcLs71AZtQajZwCJgkGIq42zcrMR/CLzOx0DftS2JIacEJGa9MphqGz/62iB9eoaHhxjCRXXIh54AxlitjOInPeJA8uoLSgQazDXYgrNFJN/XTG3Z5D50OGKxrLpirr6diUdfGLU+g4VEO1K2BjFcjtjyy7xwpcWP26O/kTh3b2WyEH3tLj3xxEkfUZ1LW++aiHd2Vw1vJZGy04zTob6bK24skGhig324jhgAn5U0IFsmA0RgPo0nUkhZUhY4f/QZZ44+uRR0a/sVMi1zMnB9xiDB+y9hdqQrMbuam2CrcK7G99voX05qVTCzwi12tKXK32263yeD0eHCyla7Ekvo0dedxB+lWmwzcrg6zTNdpUx+4f006GhSFmqJGUC531N0hDlZiiKQHWpvr+YIiOiXfhYzErbxn6c0pjA6jf8ZwnXHU+W7H9aoDue9TGTLETkzIOkSmwB/5Ouag==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 02:37 AM Pavee Zheng via B4 Relay <devnull+pavee.zheng.gmail.com@kernel.org> wrote:
> dpw->objects or dpw->objects_by_rcu. During kmem_cache_destroy(),
> __kmem_cache_shutdown() then detects remaining objects, causing
> kmem_cache_destroy() to emit a WARN and leak the cache.

Nack.
Nothing in the tree can hit this.

pw-bot: cr

