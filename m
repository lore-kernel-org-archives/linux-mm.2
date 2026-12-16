Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 572FD606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 22:43:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Vf48inWn
Received: by kanga.kvack.org (Postfix)
	id C9E726B05B4; Wed, 16 Dec 2026 17:43:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C4F1C6B05B5; Wed, 16 Dec 2026 17:43:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B65316B05B6; Wed, 16 Dec 2026 17:43:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 93FCB6B05B4
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 17:43:39 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 23D471C17A6
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 22:43:39 +0000 (UTC)
X-FDA: 85551324558.06.CF95FA7
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	by imf29.hostedemail.com (Postfix) with ESMTP id 3EF9A12000E
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 22:43:37 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=Vf48inWn;
	dmarc=none;
	spf=pass (imf29.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.178 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797461017;
	b=KCyyaO53MBpwMLs/IyTrKrJzaesINupHCZuGl2CcT//8d1+ClvyzvWNIU37SKusJrttFeR
	d4naSPjDk5pazU85DIgIe5CgGMbAK4I61r6laU3X/kxRcuDBtV0JtTfs7mZgpXi99RDtZl
	P+ibeoNaKeEfe1Vv4rTth1tGs0v9F1g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797461017;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qtJA591n557x1UpSHcuFVDQrMOhRJfuTgJdmndbm4hU=;
	b=X/5QX8KS3dw6tnURJD4pGyHG4jiZnAb5w3gFEfRYY4jF+UqRG1VQWd3mhE7wU1S8VqyAr5
	v1FHcXj5uT/So3B/89DpGVVpzL9fkayFuTeGgOYoLDOb+kKC/3PrUi8APfKiUjg6xWY8UN
	7U6DxO4aOn3GnCDmYfTq19B1Q856T84=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=Vf48inWn;
	dmarc=none;
	spf=pass (imf29.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.178 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-56031b4d70eso1474071cf.1
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 14:43:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797461016; x=1798065816; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qtJA591n557x1UpSHcuFVDQrMOhRJfuTgJdmndbm4hU=;
        b=Vf48inWnoh0d7IAozsc/YfjPVfWf79otVuWsvI3gUafWhZBTkorcBKEv3V4d82KSi0
         k5Kvln/pRS8bmVCBVCbeplYzVAjzv0c0zvAs/5DDMOVr8t+hB98B2bpgu5W8by6QWfLu
         D2o9T0NW6Yv6nCFKlUZbxLCPW1bla1QLldnbLbl0HBidFG8Wmn71UMBk/5yNjwuvBli1
         qcb1Ku4djn4ythDW5oR9/4vaTe6GFbLwg9siMSDXoPn8M0Qsmjj22Sr0o5GGNMB2sQbL
         6/8cQ//OnEClTIujb4uWT828gX88HTcaACIMNGjnYLvrXtIzPL5oF5xQqi2toz+MuasO
         ImeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797461016; x=1798065816;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qtJA591n557x1UpSHcuFVDQrMOhRJfuTgJdmndbm4hU=;
        b=K1zxhE7vkL5YsmZNphfVWU50NqvCIK1I6aeKa/3FAgocXjGzj2LCW7sTep2l8QTsSk
         M26LX/tKMi5VyOe83pNRItbGs0CPTut2Xg7Q32gAEComBDYDBbpb1O7hirEoUsm8I1a1
         nUXgPzqh8B/3AIqZbX+6Cw7Wrzp/LSqOjc7Ntq2PVhVZn7EsNGHKgzChqiad6vwjHdlq
         QbVzMJ6D0YmwVkTXOrBdUFNRHrh/TKxr45J34G1WOK4HXFXaoWgzuua16jvbn9g4Lvnb
         l8k8tyo4XazbP/1h/vmejPu4W9wqa0Lrd/6/6j1U3wXR9AKyWLjOkf/MA6JeDVc/+ZII
         O0Rg==
X-Forwarded-Encrypted: i=1; AL+hErGSxkIYKBQeWuNCgY+CrLagcTrb9npFrHqJdg6E914mKGnZchXlgtSVWb8gAhCjBu4vazO8CScpeg==@kvack.org
X-Gm-Message-State: AB4q+uHgqDhTH8ABK183gG+J4sQpRLJemmlQRRl5BFrokuQaQJdzBrrF
	QetUBVYeUqeOZITmzcAbirlXPorNar7wpurSVJhNAfLAuFSxosmpV245U3hCRsintGg=
X-Gm-Gg: AZFdTZcAIHgWkjhB9adDoZ6tExKdPg3YUa/VvW8TWEsTZMid9OXBdWdaDe57PK58pEA
	KfHRbxvQwcR24vWe31mEMxy599lovx2w7cukboiCHOmzNWegB3zUTipqUPEJdp0LP14LFd8zpVe
	eRGiNEYOr3rHQyTO5OCmIc/mQLw6mg3g+BnhP9meq7epBD18k8zHRsR9wOqZPqtk5znSLXFPMz5
	Rym2e9af2mgDtLUEWiylt9oOa8yABMAVVSzoq0eU3tEvqZ/Sxd21jDtcIA7mEgFVagNexM0d33T
	bz7KyZ9gz5rVDumom92vAxZPfzjEdbXPXx1vfNaRvA7TgMnJWwkYReeF+hFn4Wr54UDLjNglPvy
	HrakdJHZelWuPtiDgrL96HndmdY2ZunkeuYb0tMlvZkMLjNvEhTyjMGWWLUDsthzo8kjGObXwj+
	nT2j28MYZQfrRbZWUvgvJXAp2zP9LFTgbkpl2v7sfB0q4waFIDkUjK/iQENUccU6oPhrJKeuhm+
	kjx0ia1JZTycgSGuccPKH7Hm1Oq7aBJno4qwVoIdAF/8eApIxI4HLtOPSYKrERhlxEvMK7Enuja
	HsvgyFihz4rdFOlW9JZlBlhI7+0rXzPK3qJc0FOXhfdr6zFj88o/X65fRBbGcA3WP+VjRAxUWEM
	IDb9+hKXDE55f2TsM7UH6yIPjYzGrT9/Tmothp2rEgiSw4VoT
X-Received: by 2002:a05:622a:2b46:b0:560:2aa9:f7c5 with SMTP id d75a77b69052e-5603fe45cafmr58935041cf.36.1797461016180;
        Wed, 16 Dec 2026 14:43:36 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e086ed9sm30434461cf.4.2026.12.16.14.43.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:43:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 2/4] mm/mlock: don't mlock ZONE_DEVICE folios
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Hugh Dickins <hughd@google.com>, 
 =?utf-8?q?J=C3=A9r=C3=B4me_Glisse?= <jglisse@redhat.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Alistair Popple <apopple@nvidia.com>, SJ Park <sj@kernel.org>, 
 Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
 linux-mm@kvack.org, linux-doc@vger.kernel.org
In-Reply-To: <20261216-some-more-ai-fixes-v2-2-547e9a8dd805@kernel.org>
References: <20261216-some-more-ai-fixes-v2-0-547e9a8dd805@kernel.org>
 <20261216-some-more-ai-fixes-v2-2-547e9a8dd805@kernel.org>
Date: Wed, 16 Dec 2026 17:43:35 -0500
Message-Id: <179746101507.2840938.3195559954730113653.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Stat-Signature: grh8k6g8176qzbu89srfsi98gsmde5nq
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 3EF9A12000E
X-Rspamd-Server: rspam07
X-HE-Tag: 1797461017-959972
X-HE-Meta: U2FsdGVkX19HUBbOrhQ6YRRmsVMEaN5lCMjv+PPtdjTAAInBhKO+C5NAC5GbCcgf+EA+Is2kFha93erAXI+lPhkzszV++MFxoByLWxAl/6SOJYLJLpR8F9ZtNbwR9JyDzQm1tXm7JJG9CRF+7jjImDyHRMQ/ZuivGe0a/LhQlchtyZ2NQti+f5kqab61OTinOk119f/tDRn0iFM3EJoSFMwCobO3BPnJz7EHrNYa5wcgFPITbVrNRAhapM+Blaxmc5DAINLWUMXQSBKxm2/Jo8fRQfnqgKj3vDvgKrz06n19YpestUEFs15dFlFuqz+29VQHoAzeJV8Gg7tbwUKnheqrmL6/Dx6h4LI7lisFld2NzYkel3TFtvJ+QJNZCZJ3lMVvHPYOUqrykQAH894SM2ty01P0r7TJzsnFxuVzl5+Vjm5M7q9McIFhMeuDr5vQjGVBdbvfWptjTrumBtQeUq/xsIXdvqqvycVtSqzXMR7grhBzvKByNC4+MHOHA+DoY02D/ntWF9R2NchM8W3y64NtBp9ZEo8xUF6T+o9TICb/Cma/9TTlZbRq65zcUvtTLN+MVycitr815EGnf3auUDnlUJ7fI09M71f7KPqei6evHGuIwA7MOBbeTlSERyV4nPgQrdKY3+qKyx+RVPlycH44R2ZO+lDN72N0uUL5tElytUNePX/qcF9eif86lEk2lQSGS3yrcTlUBO158JqXfvppEe4b5FbbSlWum+heU48DX2GW9j6XDVs43dwkVPXI7teCUtoOINr2S1QLzpWophpiW4VWNuvsS+R/d52xRj1i65lKZPKARA/SQMVAchPvti8RUCoxqL/wKULxSdMJCr+xFcbDi++2Ewd3bzRBxTCBsiujq+nTohqEspLhd3IrPX/uxgqko1eTMC6P5agYr+u630Z4b73x5z6iXSi7PwcDWAgbxFHQnnnV/CReVAttfEU5sAMz/HrKOI++wDJ
 WC5OAFgd
 m5xusUceiiOc1D5FH/fX/RzKOrBU+x81PWJA9JtaXj1JG6GD2QGMYDcSkAK1oHri3U+0gLR5X+CnKzDnxuM/Tch+wss/Oe6QoWleGdjD4Tieh2SH8Q2afJ6SiauzBi5OgsJkfeF5tbjoYeeabqZ3wUuzrPFww1YiIPPq4CyKP5+7cwp+w9FEXMKDWjjYYHsa9nwdxkopyQl0tILeT/5eAEfJ3a5RYJdZjmdOlAvBlH5nPKQHNaoFVIHo7lDayZeNrtnTjyWkJSzfX5RxgNnY1DdYr2RCviOZ0r0zfn7GE4+goe2NkaprFQ2dsiDT2ZnAbFyGzWygSm+YAirCmzyYMYXPrNRIlvSsHb6LDbcdCisOcVb6PoyU9Ga76r+1bucBmji72mMR/tKdZRBqEQbFOsk1IWA8NrO7UpUAkTgWKoKJ1LZZD97nY8iT7uJRrdTXGXXaww0CEFiq8gxZm6ZlyLxlxfez/0Qorz0dlS133PnY7jOCRYU4f3Mv4WFcqveFA3X4T8m0isIIv/fzKhShl6YJi5HYn6q7r8Zcjdtkj9tkjKB/xGFfRQJ9zQ4ZlVDcOpalYRcPHHmqXK8SZkJKTnzkLyg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-16 17:52 +0000, Lorenzo Stoakes (ARM) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> mlock_pte_range() skips device-private entries and ZONE_DEVICE folios
> for both mlock() and munlock(), but mlock_vma_folio() only checks
> VMA_LOCKED_BIT.
> 
> So when a folio in an mlocked VMA is migrated to device memory,
> remove_migration_pte() mlocks the device folio via rmap and nothing ever
> munlocks it, leaving NR_MLOCK too high.
> 
> Fix this by skipping ZONE_DEVICE folios in mlock_vma_folio() too.
> 
> Do the same in munlock_vma_folio(), which otherwise takes a reference on
> a device folio to queue it on the per-CPU mlock batch, so it is not freed
> until that batch is drained.
> 
> Fixes: a5430dda8a3a ("mm/migrate: support un-addressable ZONE_DEVICE page in migration")
> Fixes: 3218f8712d6b ("mm: handling Non-LRU pages returned by vm_normal_pages")
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ ljs: drop documentation change, trim commit message, skip munlock too ]
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
> Reviewed-by: Alistair Popple <apopple@nvidia.com>

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>

