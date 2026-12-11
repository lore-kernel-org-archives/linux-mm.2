Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6A1AC606A336
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 13:49:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NgroX05r
Received: by kanga.kvack.org (Postfix)
	id 21DDE6B071F; Fri, 11 Dec 2026 08:49:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1CE356B0720; Fri, 11 Dec 2026 08:49:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0E3F56B0721; Fri, 11 Dec 2026 08:49:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id DC3BC6B071F
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 08:49:21 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 6E5A880A5E
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 13:49:21 +0000 (UTC)
X-FDA: 85531834122.16.1B2AC26
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	by imf08.hostedemail.com (Postfix) with ESMTP id 84C79160008
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 13:49:19 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=NgroX05r;
	spf=pass (imf08.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.135 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796996959;
	b=hfFxysOtaVZ0yTaBCAuUfQjxFDBlgckPET7pVN31/LHegQPpSBwo2uaKSLYBjtzCAyMmCO
	q0mpigV4j2tgUaTdZANy6nUZejK7oXGKt+1iOdazMnQwvzpeHaZd1HhLGaSv7jLIf+Bsxr
	vP+gynuthRhxRyKyWBryJrKGf70tC/g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796996959;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8gX/OMrWtarzqJO6xvorR9RUSRGMKkN9LiV9HqjOSv4=;
	b=aFhASStuzey43AlUg8w87pXZ8cs4NP2G9Ao86xOXZ1xnKAotpeoHtkrnt+0Z4j0QFwRns3
	BmCi8PA5Czy3sizsha9ul42J/gFd17S+0qrN9TGITGptapFlm640fbtjvB2Fj9QZoqRPdg
	X8ApCJXp9ZD4aKARGsoWH0Pcdvglwhg=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=NgroX05r;
	spf=pass (imf08.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.135 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj2-f7.google.com with SMTP id 98e67ed59e1d1-3b532dd0fb2so233130a91.0
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 05:49:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796996958; x=1797601758; darn=kvack.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8gX/OMrWtarzqJO6xvorR9RUSRGMKkN9LiV9HqjOSv4=;
        b=NgroX05rFzrP4gpk8RFHJUXjIEMmPBLWXjtNE4dLwNjBIDFYbccGEbXUrLN3uEuUvs
         a7fL0mYoclf/rTcpXLkKajafuMxmCz8Q1sAxEHUJreuXeV5m81YqfHSjH2zXI4A4S0HL
         hNG4ZJ8sGpBdNuN6etqLdS8pueoFaszLc5LfP6EcPz/caCvABzA3Fzvw2/VOeG+HA0ly
         KyUzS4cr6xYJfghb2GwjArkSVZjd1hg7zhcqRT5kGBVECe1N8TGklDkduLVf6RTn4pyi
         UArpCy7JxsFg36UDHnD+8jHWSa5ywAqwWOY5wsax6psWLGmHyiraUKKCtKXjaQbJJDPa
         vvbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796996958; x=1797601758;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8gX/OMrWtarzqJO6xvorR9RUSRGMKkN9LiV9HqjOSv4=;
        b=uAuTEw2moXX/a4VJyEbFppjBOf6iyPaE+NRzcScA8vBtef8hjtauJM6ak6ciHTSZ+e
         xIFbwIPPKW/C+kt8qmMKA/yNfg/nlqVcpQHYYAdxIRVtpXwUuHdYkKQZ1ZTA7dYp8jOp
         zfc6f9oOaNS3/2gs0/xoygImPcFJ29Meg6at2rw4w6BpqyAPqRIZpT922odou8RrkvIK
         3no+x98T2Wvst2Xn5k7q9+Uu+HtyJABGBBGehYduF3zB6ua3fXz7X2+MAtQz6RiIe6DT
         8trnT8KfI+M9o4teYeMN6YEEnG/wtUBUi46RkJTTKxxPr+ibxFwslPDiWMRYpxHzQXQa
         2Wog==
X-Forwarded-Encrypted: i=1; AL+hErEVNy/OuRw+iIz0OVvky3il57LuyXn/RVmGBZegHkayyBVjKEZLamuqMVbwSjgu8MzB0oJFc9Ppsg==@kvack.org
X-Gm-Message-State: AB4q+uGoIA4lgxmw8DQMk8r8nU56cg1AhAA3GwL3+jSzRUkLO8O8rfoa
	D/P2qlx8Is0dTj+/GlFXj1cIubdxDsDCHjwW3chHPQpUiJwDYDkRor9S
X-Gm-Gg: AZFdTZfKokRpxezjeB6S/3AqHIot3vxEGp9YxJo69uGTov3TImHIqiJ9R3gSaEcRfIm
	Vtigj7Sm2ABEg93c6VZGUiz+s7Yj6Ge/NKVl1XQNLbIPTQkNYH7wDmnUhehF5zUhTqlKwbaybMo
	JbLFsFn3SZGKMHy+gIX+yiU9il1Rme67+8MItwFonLDu4sotr+Vd+X6K7VIolF7A74i63PBFT31
	WVsoPn1nD5Wb4bCps/VWgdTmd8xZnQHcRPcj9EK0BCZV/z1NDg4XBfflu+iOTC4fDKXGdSRX3B0
	WNhR/oLWk8z+YQOIGZChtcK7sKzpIoVCduX/NjKs3axzgI4IzbKQFxyQxvcJ+yRJrxw2DrW8zXs
	BwvNcr3d3qqM76J+yQO62NBF8uucLXYDB6SxXB3pwpoUp4PI8/D7jyykeus+DS2pW67BkL5UZZS
	F1PXQCmSvAuvA3Nwf7wuXcLodcZhCZvapV1Y7QkJrja3yooGDRkf1TC5Wtck8+azJBlHi04vU/I
	Fv4Z9B714L7fLzcPL1p/T6QFlyhELdU+3FQG+/EVuUQnpyV+oaCoUZ7dmLD9mvFOdVvfl1gxVJN
	8DRDVtu742AHreqrSQajwRHX7/wWKBpZoWC2fAEHVJIoz0xt3YnFIq7Qm3DgN0zZ7srGR5h/+sj
	0qUG1M6onmdp+if6aGER+iaSofK5Ij89DVcmMr92/VkZIrWvLZGjYGYLB6OEsnUI0MluVkAWipj
	fKSAaDRrE=
X-Received: by 2002:a17:90b:3b45:b0:39e:4c81:6c5f with SMTP id 98e67ed59e1d1-3b8ba6b8370mr2278124a91.26.1796996958311;
        Fri, 11 Dec 2026 05:49:18 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d577csm3837636a91.9.2026.12.11.05.49.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:49:18 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 3/5] mm/damon/core: fix 32-bit overflow in
 nr_accesses weighted average
From: Aveline Noir <jm5905938@gmail.com>
Date: Fri, 11 Dec 2026 20:22:21 +1100
Message-Id: <179698094180.10.18404337704167177441.b4-reply@b4>
To: liujinlong176@163.com
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 Enze Li <enze.li@linux.dev>, linux-mm@kvack.org, 
 liujinlong <liujinlong@kylinos.cn>, SeongJae Park <sj@kernel.org>
In-Reply-To: <20261211030914.2026084-4-liujinlong176@163.com>
References: <20261211030914.2026084-1-liujinlong176@163.com>
 <20261211030914.2026084-4-liujinlong176@163.com>
X-Mailer: b4 0.16.0
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 84C79160008
X-Rspam-User:
X-Stat-Signature: 6gdg1j796ik3rgo7c1eprs3pare1zerz
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DATE_IN_PAST_03_06,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796996959-408286
X-HE-Meta: U2FsdGVkX1+qNjSD6Vph1oGuN2TE8zuQ3IHlspiCyfM1mtKNIncSInBZM1Nxi+d/+rz55Z25sQMea69l1RA6j3JAoS6HB4fHi/bUjrC8vCndJQ8HrTehHltC0Uzjkg4m43TrDu3jJzjALJYtHc4mME04qFTBZjCiFBIqHTZRaYOMKpqbVnt4wKLSfVPdcZ/DWp8Eu7Pa8I5+bMykGfVJd1+Q1XF9QKXOLVXoKwuZCq753rszL9vnM9EppeM59VehRAq4f1+EFQMkDgiv7XwU+QhF8OFztlg4T6+IEPaGB0853jWHIJP0l7dwGdT66FsfMWLkYqz+8ECxQWxHfvVBwRjsusAubevv2LOgi3J3guUaIeNYNpIeweCU+BS4Qy3K2OYwkAfqUMPwsJ+atgAj3LjcJJ9Ybl9YTIkJYIjq39rNAjCGhmcCxe/l9RUoPykB21CN/Y/7VKAQDtVtUMgbHj9ULOdRpx+zoVXj3VcOa3xzHPvQCdq14A0e5DXIw3YtLZjOF62VDN6xs4vQ7Bp9CT5BV/F193AePuFrpt3Zbkket0NLoz+Tq8zuTTEo3++Kd0kJfGB4SMJP73ON7P/aYFosJWCeOdSeryv50KjI2IRKv2QKYMas9CqLgLt9EUA89I7s1rPh3De3O7xPKt0dbnH0gCa0kEA2XXDBqZDcRMxmhQMsbVEtafhTshPrGNtnsAjFwr6luJrlGSEoY81fUW+7xAhEHAi3lEX/0zKs+3/paG4SLr5uGQZCH0DHq6ap0ANcc+cBewCGfWINcxi3bbiEig4oY2T7uH2uMM2RCcwO1EYSIGAixTCmwPG+QSh6zHtoLAxf6GWFbjPjcMGFgI9DYx8Hx7LlENXLxWfGxqS1Dazm22QVj/dJtWMm3t63I6+mxGBRoB5uY9lMc4IQCq2nq8TP3PLhQjFoq+m0YeSgf/HPlxE6GUaPDeQ+Lhmu/O2mRaaEdDtVNpGhLZB
 K59ZRO0R
 pSXqsIs6OdIjpe98uk35Mi0D/U2IWnvnSqG6NZMtOwvyTYIwEE8Doq8905lCL8u7KpENBfKP9W7+EvUStwM/QhM9lFVTugtb1gWpUhPEFr3+qWjbSDVucZPZcBScPV3UWxNuAJR0LoBaaz18g/3BV18/1aqTY59E6Y2Kpa5wlgz6eZX6H1Djq4qZW2Lho4AV89cg3QJpK+oPgHNPnxKLSNpoKssP5Zp1990y0/FSMvO08Vnw4Vs7EI7ymP0S5K1KwsnMdkJB7eFMWnOOuU2I0a/lVvHq0iR8m6ex6rirvOvsxDrOIJvQkfG/1yTIJeJ9vkWg4BiurEVxrofc52oJwGPZzK+t+msMGhC7u4VHXFXDYroogOwmxHfKEdJrQniJWOpKfZ5Mh6FzdAeic9mlEw7Mt6swoL34YP36gz4JSFX8avhBNyTGlef7NTv+VCfJTRdMsnFw5m4iG3RGbWPVczeMKOPROFiLfcufB0QYbO/58hqmiGb4D//kUlis0SkvF//QIlCsd9RS/VwLR3WjwLVgB/Jcc0D+Pmmx9lHT6zNNY4xXuWaBNed40/0ZiEoE26pjUIvGyOn26FgpYtskRmX6HyWqRi4FxJt1enoGi4kmXOVKCsQqBNkU8fcSk018qy+iMVN/a5xFOY7OEZ3uvVV19hZLrnxJrgYuZEOiyi64l5LhoiM+vp3RsUuOxXYCpHOH5qJBXzf9KIo+UaPhOsNy/gVMdeRp+SR5eJg2Anmy0wQOuZUh/+lqcAuhsqne80Rb+q2ffYL/xncWfuEL4fs1PMQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi liujinlong,

On Fri, 11 Dec 2026 11:09:12 +0800 liujinlong176@163.com wrote:

> Use div64_u64() with u64 intermediates for the calculation.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir

