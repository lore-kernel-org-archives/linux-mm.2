Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 754F7606A31F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 02:35:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PMefEqDW
Received: by kanga.kvack.org (Postfix)
	id 67B2D6B05B0; Sun,  6 Dec 2026 21:35:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 62C2D6B05B2; Sun,  6 Dec 2026 21:35:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5420B6B05B3; Sun,  6 Dec 2026 21:35:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E3A486B05B0
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 21:35:28 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 65FEE1A07EC
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 02:35:27 +0000 (UTC)
X-FDA: 85515620694.20.8DFE085
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	by imf14.hostedemail.com (Postfix) with ESMTP id 748A010000C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 02:35:25 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=PMefEqDW;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf14.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.167.46 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796610925;
	b=UXIMaNA5+aXfDLMqCtqd7DUk8m6XgBAKixHHZ8J0L7pVfwbMa01JeTUB/Z+m2MvEXD4JoM
	8EGtUMi2cMdigaCYfSE1hxlrYB2LlysVQNd0LVQnLW4t275XYnG4+aPFlvSWH150B6fmIm
	ls15CeTLiOeZk8WVY4jT5ls0FmltOow=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796610925;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NNSLrXZbEpiFt3oyAFXCCyZTSAVGG0SeBLZo/pIjXqI=;
	b=PaxsSz55UPIUBJK5j62skjhoO9Wd768Q72HdsI3lRL87Lhhkj9aYO7Aq2+Tilzmge3ptA5
	IDRyCGWqzyW3QsSNgp5VUK0KVTPQMEME8hSAJQEs93DeKO6FAPQCJSgoWisK20WipuDKnI
	Q+hEc3HmERFNyGSK6JeHjwN7rtOTsmM=
ARC-Authentication-Results: i=2;
	imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=PMefEqDW;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf14.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.167.46 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c39b3be1feso62443e87.0
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 18:35:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796610923; cv=none;
        d=google.com; s=arc-20260327;
        b=TTrYg8/oHQub78hLQupNPveOnOtB++3sjEFd4t/e7Q7wYH+f/JoAe2Vndy/y3o/Ruy
         Rb8V7FTRIrvamDXqIy4rZRTmgUA+RF+FPVzO1b0tOKsebCuf/FYA7jp5xbmG6kgGbaW2
         XfxVoWIogXdG6NHByJejUUxaFhZuKytpkYmDFf4X7thngtz4Ck2jx7ZpnteF3wtXya76
         9AvMwrWvR443t3Dy1KHGf3rrjaZXDaHlMJzxOhieSNU00DyNavIwkOmZWVZrLKj/Wekr
         CZRJMJ/antGnJffZ60S0TA44xSOkYBwpOG3IFBf3FanRec13b2aXJjUchSNuI9Swq5Dm
         PpfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NNSLrXZbEpiFt3oyAFXCCyZTSAVGG0SeBLZo/pIjXqI=;
        fh=c9I7UBu1+nsQl0+smXbp9M5UPEg/poWsOwYZ8+pLuaE=;
        b=TfyB+4aTuYEHo3qoRxbNzGcsg5AZyWCTX+/vKfGqR2dww+hWiMbLah3yuyI950jbsz
         d4sxjyvZOKOjmV4dVvvLuo+b335F2rpG5WZYd3HnzFbh9Pvfqruudk0RXwE+orNKpby+
         ItfSh+3K9srh3ThB/MK7XiQW9tUlL6ED543MzyHIXcVqjMTVt3xYlQIBmFhHjNWmfzQ0
         pmsyGmhn7nJYp0GX1TUBB2yc5uRYUoqVkD9RJJb+sOFYhdWfJizre4gH8MNmQedNEn07
         ytxzGrC/LZasyhxejZN1nnwFmJcjQ50/moMelvwmKwO/W0PtWppxLUuWAa3TNqM43Sub
         jZrg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796610923; x=1797215723; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NNSLrXZbEpiFt3oyAFXCCyZTSAVGG0SeBLZo/pIjXqI=;
        b=PMefEqDWEwHKbTfbwduU6PnweY6698pPRJUADPBNI8Y8fpQ6buXBInHMZrmHBjJR0R
         xnQYWFz7M4dWztmuj8aARK1axUcWH+STLN1ZNUJz0LqA0sf5RjpW8di6DChPGfpjnsI/
         i4Ngq7X/OsanObUwsMg3DgjuUxpobM9KYgV5wf5xkCNrD/CmBF8EAWvCB1E80Bp3AvBc
         usrCqnkUvWPwIsQuM+0We57jto5l4G4Vk698lfArjN2FdVu0TbQjdLIaUh0O04AWY0Zu
         h1gf+oDTXV87SJ+pgMdt7bCQJoP3twtf97oP1M4+VyPw0k7ShDIGiAXSXnvXGoxySAEE
         fevA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796610923; x=1797215723;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NNSLrXZbEpiFt3oyAFXCCyZTSAVGG0SeBLZo/pIjXqI=;
        b=Kk2N5E1GJAosO6ygcIORfLqlvu3rFPUO3F25g6KQx8/iinhwwrE1qr8dUfraHFSyY/
         OxtoCMCCCX/N3MGR/QLfqQESITiVYTXQBTon+O9PewuWSoqL7X2s+CqCYa2rVnBm4uBw
         uQaYWQKG6Y3PhEvcxLsQxLnn9E7qmPJwq3/flzg0ZOCcf8QkMz/AHTmDGE7bAHRzecfB
         7ATga6JeK+AUebvEVozMEGErFDV3o4gl5q2dVYxH+NgqNirs/5qeNTypz9q5HxR+8bVc
         ZeL3/aWcIqrMMupmKb7CxFTLT9+GDccxsHBA7xyQPqZ5EQynzOPJf317z/bIApHXigdi
         kD1Q==
X-Forwarded-Encrypted: i=1; AL+hErFMSrrKhyx4R9YveN0H9aKxaTSZAgVZwno2l4fMA4rXT7p1GlV7U12CipzBoufP+adrlNc/aNH4+g==@kvack.org
X-Gm-Message-State: AB4q+uH8lGhAkzFzGaFJlhsg+3w7MdfIcISZRE/zuoNrdMjkEovFXZsT
	hkGLgfxZVHCEV6dUleMKmY/H94g1KdX0sChCFwsykR2H3SF9hywh9oV2ElyV4AMLrVMzqlACNbs
	hNZxxs3bxkRIJcHUkaR2lYBoQSLD8CCs=
X-Gm-Gg: AZFdTZce2p614jQGetCq0Bk8mjzE0KLPoQVIT5CsHsfxjYWv2L7psPoEnbYBlD452Pu
	1iY+6VS5Poysx4lA835/x+i3wKwYV0OFM22HuWLuctKlQB1Vhvv/LthleNS8O+mX5Y2DHiduI6f
	2zYkcb5NkdnXB34uSIoxzOFH6wpsJeNFBMR7czSJT3Px94KjV6TujXb6RfRjLoJ/YFHoBMY7UxO
	9V6GJX1saqQ6JlmTvsCysV1mzbXgy+F1HTaphvy3/njjiY7Urj/S44HBnbsggHdTNJFPIOBEdHp
	F4kmVDlHmNfRxD4r/UeOGXUJTxUKAMi3gIZoi3CEHnBJjCKOPmWEqwOdpG4hWqtx+t5ECSa917b
	TUXzxTCva1oXe5fBXTHkgQFRoXAkSNmwSNrFAzw==
X-Received: by 2002:a05:651c:1403:b0:3b0:2349:7e72 with SMTP id
 38308e7fff4ca-3b023497fd8mr4352561fa.1.1796610923488; Sun, 06 Dec 2026
 18:35:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261205033951.1811578-1-hanchuanhua802@gmail.com>
 <20261205033951.1811578-3-hanchuanhua802@gmail.com> <sashiko-outbox-251056@kernel.org>
In-Reply-To: <sashiko-outbox-251056@kernel.org>
From: chuanhua han <hanchuanhua802@gmail.com>
Date: Mon, 7 Dec 2026 10:35:11 +0800
X-Gm-Features: Aa3M54re-Ra7396qWprsJN4DL7j35cg1CQVl_8XHZp5cynubTc4o8NrTUa0frIY
Message-ID: <CAD0eUrbB7P_vNcHrMyjV0B5pNZoE+9AcX-48uq88Oxsw6CKU3A@mail.gmail.com>
Subject: Re: [RFC PATCH 2/2] bpf: use try_lock_next_vma() in the task_vma iterator
To: sashiko-reviews@lists.linux.dev
Cc: Suren Baghdasaryan <surenb@google.com>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Chuanhua Han <hanchuanhua@xiaomi.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
	David Hildenbrand <david@kernel.org>, Jann Horn <jannh@google.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Barry Song <baohua@kernel.org>, linux-mm@kvack.org, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Queue-Id: 748A010000C
X-Rspamd-Server: rspam03
X-Stat-Signature: npdmm4j5m6fyp9tcwpjrgq3d9dco1xb7
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796610925-236350
X-HE-Meta: U2FsdGVkX1+oxcywZr6TAy473CiUW6DtE/7YTyUU2EkeGKuaXxnd0H+ZyD1HGhKQ46or9i7L6WuqSm1VInErzYkyHRxWxNYuTCH8nBrbLdXaXdSCQgkFx2vamt/F1qb2HdkEqLC+1f4UnP7voeq56sF13I28e3siQFIKCuxk1v5mVhbcJD7nfJwVuyg0CG9BBdbrTHMjHnXD1TqBGTkmn2PAcLnTmxeae+7bE8bhSIU88EllNfcPOe4y1gaQi9NRnZ+SsEQAqD0fKMKVKYwhkPoC9zpbnM36tbiyeSMl6NqWN6VxjIAI1RNQu1+yNCy8oUdXG+ul1vclmuRvK01W050gwJrQwwsAjce+gDjWJ2pE8PMlnGFNdHfxcN/rczyMrrgYAUt7GHFox72fMNgjoxMVMDMw1COjNfyOc3cLdXf1D8ZkBsB8zwvcQtk1LhlF9chLbeniII0MuuA1CYxQTejKSoCN25W8E6lk4W1SGBr0YjrFtBfee2LNmlY0h4rfrqR9IQqENx0AR/rdrYJLYttrXNlsPkvW21DA0E6gbSeOV0HrlYmfxlwvS7/kGWJId12gV/K3ibrCGflx6M9LkgRzNfMncYNQHMkt0Gr8jE66/6oP5+6enkUMDzVR7oX0MYSZU1SwxzOsq3eAKET9CkKy/IXob1GbO8aEgfzYkhFQbnUpXuwYrB9lYewCjZo2FH2jxMDm90WgcUEOx6SA04crRlW04i8mlK4uWuGMQ9Hf48kItUKzyxVdjk5vLKo+do/IWG43q2B1elmpz2XxO94nOVkJZ9Yua5D2M7Fdp4KfZ5MXyI5owGV7/AQAf9svjlSajMEFA9XrAs8XIgZw7LPUw6NK3Mj24HrrwvUsyNWYtDmwWlwrIYShZJ0ZBJFkpKfpjk6J2oFfReqD3ODtxAZqYc8E5geqFTjVIwIAnqe/g1dNEZjjiLvKLl79Kc2b7uXg9zhM8p26vJocToG
 gmfFUQ/M
 JZ3YErblKFNT6GNMpXQTMYBJFRhq8vrGdNJY/yhAwzvjqF4accgM5ZA398TyugUc8mEr7uNkBGD5n1cmlfutR4m4rTbVYFDC0r6PgaePWg2HSjDeMKenR2FA1kzOph1DNceC2F56tzpnNmb1oEKV5JTgTNfWbVD1aFnp6IJAaxrhWKSG1DAijplsypAwYkKDboNS/axgNE1/U/2ILn/uUh8zvotigXWnPgPMWIHW7i+1jSEuBeA1EhO0iZvSzNReSIhdi8/NYWYz1jyHSkn3YkprPLAqmpq7bmhy8TfOwcmndSo1cVG66WVcWH3jAoBhYXN6cTYWG1vialsRRGxKLMxjG0RSnFQ0ArmvMqFY215fYXL+WlnApbj+NH2mZn6ds+/0fF5mQuK/3xyI6uo9uAPgAv2Xwue5hQ/+jGPHF62lbMZQBmu/Woydd5myHqeZgjqdZaFW0amz2l1Oq6+jfP/hq8SQCH3dLZaRPHJEF6yAd8W+d+baxcQ3vebA4VSjtVNEXcdEKMX3Vqya4UgT+BAuBaeb7Luicokttn1WrgvYOTHuwwT2h1UhkqVJlwgpTNYV9Wo6MLBpkxeql7aIOSkOF+fgl5FB8zA8Ow0lbFeIK3cHiNAX1O8mY9FHePjMbowcePvo7HsLhwhe+6gz4IdKCN6wJckZdEEod/K1AH6ItFjG0Q5XExgCRoaBtMCFkXmMzl7pDgs7fJbqUQXPp0IXHfA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 5, 2026 at 12:11=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
> [Severity: High]
> Can calling try_lock_next_vma() under rcu_read_lock() run synchronous
> __mmdrop() inside an RCU read-side critical section?

Only without commit 44926897b6c2 ("mm/vma: drop mm asynchronously in
vma_start_read()"), which this series depends on, as the cover letter
says. That commit is in mm-hotfixes-unstable, but not yet in the tree
tested here.

> [Severity: Low]
> Does removing this check introduce a 32-bit wrap-around regression when
> data->next_addr exceeds ULONG_MAX?

Yes. On 32-bit, an addr above ULONG_MAX is truncated, and the new code
returns the VMAs above the truncated address.

--=20
Thanks,
Chuanhua

