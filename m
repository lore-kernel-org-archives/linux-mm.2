Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5E8F1606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 08:01:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=FjC2Bs1b
Received: by kanga.kvack.org (Postfix)
	id 202EE6B00EF; Sat,  5 Dec 2026 03:01:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1B38E6B05B1; Sat,  5 Dec 2026 03:01:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0C9816B05B4; Sat,  5 Dec 2026 03:01:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 871FD6B00EF
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:01:54 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 188CF80320
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 08:01:54 +0000 (UTC)
X-FDA: 85509185748.28.3EFF6F7
Received: from mail-yx2-f7.google.com (mail-yx2-f7.google.com [74.125.224.135])
	by imf16.hostedemail.com (Postfix) with ESMTP id 15632180014
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 08:01:51 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=FjC2Bs1b;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf16.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.135 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796457712;
	b=Dr3px7bgqGdK0yKAlOokDXH877bVedm3LeLjmooETphw8bsnTOERtswhnhN6OqhzbBLBRJ
	lXuFN7m5W/wcUaQEMxH8SAKtsQIiO9JdPrklIzvIKBf3PHMOxMpntocRAN0TrsxeM+rRf2
	5KpaKFF8P0PZCiuqPq582aputhwuSxA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796457712;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZPSZySkF5pUO/9msF0qVa4Kx3hhO4gluHyEsPQIasyI=;
	b=arW5wiVLzDcFxI6GfewT+W/tOYAezPt2gNWJnEmwze4cS8VOrX5QHCf+hJea++fUMPyUU8
	baQa9MrGU9gxd/f/4du0XAUYu3n9NOXHKpbrHSBqDoYgVfojSlIzgRZTrKENW+oDRA5GiU
	Qe0kas9L7lNRl52qo3SuflUB0axuN0I=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=FjC2Bs1b;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf16.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.135 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yx2-f7.google.com with SMTP id 956f58d0204a3-67a3d39e406so688799d50.1
        for <linux-mm@kvack.org>; Sat, 05 Dec 2026 00:01:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796457711; x=1797062511; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZPSZySkF5pUO/9msF0qVa4Kx3hhO4gluHyEsPQIasyI=;
        b=FjC2Bs1bVwzW0a6AAToHOB6hWONg209VPqkTf+AVULRx5V/N0Dn7yNcsW9hdI970PI
         YXuO4Ho83f/nEtTEMPkg4rCsEP6GQ1nSdajrxuuVtkFx5FSunY1H2usaiJSxMMsa0faW
         YX/krvyUAxW9nNH/NsuISYx4Ks4FESsC3Pqdw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796457711; x=1797062511;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZPSZySkF5pUO/9msF0qVa4Kx3hhO4gluHyEsPQIasyI=;
        b=ruea3IXo2PeQ3lsreIebEUkwCHfi/ox25sJ5RqwX72z2+0dOcwO7iQSDsAv3oh4HVa
         10v661IdZHF/wjjuo9XwTjPoI5m3pmX0x1VPwwELVtXVhd6napQGnw0FlfWzkcmNGXYw
         tVyBqcCvdR+YQtSpjj7ruWl/lP96OQezU7LRqMLPPQrkWcHScEFIj0++W9LN09likN3q
         FFPvkC/8TX4n3Nk6KoWBS9VNENN/mrs9Fow398rpw1uY/bJlo7u220P3w1bJnkuiSfp2
         TZsjm8PLNIJU+RgasV28/UlpXDESl6FULmr2dWyCCsz/C0K7mxdX8fFsWzYicwjZ99Ht
         BiOg==
X-Forwarded-Encrypted: i=1; AL+hErHa6kHFCe0YZa2Ayr/93RkQFbfOXCRqPtwwkOZHst7ZXSH5J69EQ1vPyH/L0zDkAlSNXrjjTAK+5w==@kvack.org
X-Gm-Message-State: AB4q+uE1/8V2G9772BEeDTK4Cv7heZgIjpKMN6I7KZ4FWP+rdmVYHsof
	ibYq6DxgcIciZb0IXqMkVQzyQsMYlNiRuLXlB89vDnqd9GetjslpLXTzE8wx5P3Yrts=
X-Gm-Gg: AZFdTZcRR+I/HAKiYGK+gF2igzdUGm3zLD4ChkYI4U/UHJS2fZaAFqJoxw1H3f8eJ8Z
	bw92EoLgPXp+Rpb2p1NQ4BCJVQckmZ2sSOkkCCIaQ5lT6iKyMBWb5ooIPNUirV42clJk9G8c8MA
	kf6B+cmcl1A1ZO+S61OzKRprJ/p2coSTN2QTftjg2zUTGci+5e08nZEV0ggwXuktWwfa9lKdGWF
	0f/f+Dex/wpc8BcLpu1/po4/AafE+U24nESUjeH7LyjkQ9eJbowIBZHcFgIYWQgIzx8RUmDu4R1
	2cvC6sipMFLvgLTEp6ik11yAsrbOM0Ui6+sYbkwkbhcmhK2JeRkvSrE+UEulXmP4YkfgsGgE1Pz
	BbtD1RYjk9Unyu6ZzMWh+gZd0eh6h0xx4k4JGjgiMA5jdOlaY/Er3pA75dG4KdUi7kmjbtWWXRW
	PF863LbPSSbxVjcNXINhib2I68dWPTusZ4IbNtjJD7MU7ox8mjG7zVTpTZQ0QPqWsL8cSWjhCmx
	gIWfvrLSUw+gPT1t43MF6Je7XwLXfhHYsdATEZW/DR2m6iGY9XgFFbux6Xk5tQZH83mUwsehOMT
	CQWxdi3yO8PcaUdysgeF6+6YGypV/15td7RojvGO3Tsgm1nu6zz0jHQkC94VGX+0lz34SIqg9aj
	9I7HR2Nk/urVkxLhy4CIELV0+bAkXSGzDoLpRkqz4aT9mIECMyyjwiGRTXuF7eO7/5I3Sw8t1VU
	I333vyzdMaPqxq4rdlOGR+DPMp9sO4IjZkPFkRCEzJawa3EPP4DFP8oRO3hejmOrWKkrL2JK33q
	BsmZUNYZv7VPL7uaGThZ34=
X-Received: by 2002:a05:690e:4894:10b0:67b:f414:d8a1 with SMTP id 956f58d0204a3-67f7241357fmr1627124d50.56.1796457710837;
        Sat, 05 Dec 2026 00:01:50 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd06396sm2134597d50.11.2026.12.05.00.01.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:01:49 -0800 (PST)
Date: Sat, 05 Dec 2026 00:01:46 -0800
From: Chris Down <chris@chrisdown.name>
To: Harry Yoo <harry@kernel.org>
Cc: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>, Hao Li <hao.li@linux.dev>,
	Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>, Kees Cook <kees@kernel.org>,
	Marco Elver <elver@google.com>, GONG Ruiqi <gongruiqi@huaweicloud.com>,
	Jonathan Corbet <corbet@lwn.net>, linux-mm@kvack.org,
	linux-hardening@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 0/6] mm/slab: Support selecting slab hardening features
	at boot
In-Reply-To: <axHy2fPB63lBBoGY@thinkstation>
References: <cover.1794506262.git.chris@chrisdown.name>
	<8b6e489a-eb73-4b2a-ac65-dfadc8c73bfc@kernel.org>
	<awu2R73hy6gULDkz@chrisdown.name> <axHy2fPB63lBBoGY@thinkstation>
Message-ID: <axPE6lO8DX_xBx5Q@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: zpg9dsj7tnb9e5pbdo5ux9ssmj84tsyr
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 15632180014
X-HE-Tag: 1796457711-795555
X-HE-Meta: U2FsdGVkX1+8WoJDDlFiCajonE8LamHzLLuxmP07yQusSey7oD+OH0qp7JKlj4XIOh/AeuhA7PQcqVl6Lt2+dLvlBj1B/TZog+YOLfuMqexkZRX7YiwbNYnYbRS2f68cnC7DaoXbhTaiAGJ+Xa7I1Ufnbxusp/EDFNlRcT7q8xG0mW8zafp3TuHqAlaB1boUzkTqLgYW/cbPZ5Rnw+AilacJ2Bi89uJ6vWlIToqWPk1P9l1C4dwjS9x382Qr8IbLUEFgElarN61IfMdqJ1i2xPCXYIt6ALnEY9Br2YFkmCoyLjm0yvxTwhmF/7P/9HiBDhOkRLB941kMydIkXgzvltqJQx6xanG2FuR0bSaY0uQWZLnrbol9GlRsxtvKrtWdOrxE5lqAJCGdFThieI0zeFZApATrpbhHOqy0ijk042iIyl+WrN3B098BExIVNieTMPBt6SRVeBrJ2V9y3fm65srpJf59eAs8m926Ll2YLaRZkEKn848Ivh6edG+33x5rqXMU8/yI7onBIRJP/PDC8DhMhuHc3ZH2wV+73RoSlu446RutALMc1yA/pFFu6/gN0IjUtoZPcVbg88/3M3IjYcuv1fOD+0k9RhZewzwxE3CB8iDr/SGIv6+emU+n8BxcEPMknbvoQeRoJgwAIc8Mh2Oho3g4B60QNU4BtGRenxLFUfnJz/FTn8uLIOJWCwAhe1AkwWQdoh+QIKe1K6c1PdtY3iHb5ZOLh7ZgsMu6nvTqWJ126Dylv6sXRFb7IRQLmp6Bxfin28pfSkt0mw7wFmRnRAACBk/xkf4KZvIhbUYslHNq3yNUugssYmL6ZyOHOYkbXAi8Agfq8xwIolfqHnMVCTmrMgExRw9pjYX2bxRnW+qXZ7TXcfRPXRtvHkrZ6Ikqezde5QxsykyD0v7XorlArudxcE1IfpjNeV2XGqxaD209rBrulnZWqKtuZYBvLs+5okxsFSYQ8sMPBW2
 LWzg5GM5
 aB13CxDjyPXejopB+D1AdmMncc5WBfN8l2xulLFAlad6Kajfn8yU8ZyxjXxKLUoASuZA0Lu+6eWC/jsDwgPF9cCV1AzIo5UYaGnBOqcI5NIG9u8Wc5QMwsgH3yKi4b4R6MF+KIFOm6xmNahWnu9JUi9r0LlTh9Xub61J4jywy+O0RVxezaBxWE3l1rS0o6PL0lQpjRXekE20A/o6gPrckZt2VbZJn1A2kafftcLHRjx0R+BjGYfhy1pw9iLW7tRK74s87TCgHXaE4Q67EsowxuD+aPYPXZ/ZhOm4fsumdqPF7Omj1c/PpT11gGduJuLJHESaknsOD7iMEHOdRzBzU8pE8yKLx4rFv0DYrJ6VPuq2N5uFgs021GGtEnFfJ2AkeDjyBA/aAbfrPYIXby+40MNP7GEceEMjGNwn5dQ3cpD5Orfacigq7SCdUyRzjBfzBPXeCdlz09ZCwa0yOmPYl33lNr5XQ8nVfo8EdHbZo2YmuIsHJsqt52SwDrNrZdOmlecq44MDgA82OvVLAvApEQfrsLkuX4kcSkHrjPGdbRhcnaTaXYh/sGyNVPYaqb0H/gYyoCNyBagLQrMNGDDjqZNKBTiFHtFBjE1FpvMTsAnSr8qV3OiZfoweg8quitCuBJ5bV5mOu23sOhIf8TWPLAQ2Pj4K5ECRBY8te
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Harry,

Harry Yoo writes:
>For SLAB_FREELIST_RANDOM and SLAB_FREELIST_HARDENED, unconditionally
>compiling in the feature has negligible overhead so we could instead
>let them determine default behaviour instead of introducing _DEFAULT_ON
>configs.

Do you mean that slab_hardening= should be able to switch these two as
well? Since v2 the series only makes them default y and leaves them as
build time options, because their cost didn't show up at the system level
and so there didn't seem to be a reason to switch them per host. I'd
prefer to keep it that way for now. If someone does need that later, the
list syntax means they can be added to slab_hardening= then.

>For SLAB_BUCKETS, Vlastimil is working on making it less expensive to
>enable at runtime (which is inspired by your series)
>https://lore.kernel.org/linux-mm/20261203-kmalloc-entry-rework-v2-0-d718dc4fd906@kernel.org
>
>  "If this is accepted, [1] should be rebased on it as it makes the
>  slab_buckets boot-time handling really straightforward. In fact
>  CONFIG_SLAB_BUCKETS could be repurposed to only control the default
>  behavior, while the code is always compiled in."

Yes, that sounds good to me, and it's a lot nicer than adding another
config option. I'll rebase v4 on top of Vlastimil's series and drop
SLAB_HARDENING_DEFAULT_ON. I tried that on top of his v2, and it does
make the buckets side a lot simpler.

>For KMALLOC_PARTITION_CACHES I don't have strong opinion on having
>_DEFAULT_ON flag for this, but I'd argue it's fairly reasonable to
>assume it's on by default when it's compiled in, as compiling in the
>feature has _some_ overhead already.

Agreed, I'll keep it on by default when it's built in.

Thanks!

Chris

