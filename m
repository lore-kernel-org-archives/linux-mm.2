Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 868AA606A337
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 16:13:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=A0itgrYI
Received: by kanga.kvack.org (Postfix)
	id 17EE56B05B2; Wed, 16 Dec 2026 11:13:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 12FE36B05B3; Wed, 16 Dec 2026 11:13:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F39946B05B4; Wed, 16 Dec 2026 11:13:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C30C76B05B2
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 11:13:43 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 8517580AAB
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:13:42 +0000 (UTC)
X-FDA: 85550341884.23.7557A05
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	by imf13.hostedemail.com (Postfix) with ESMTP id 7940720004
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:13:38 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=google header.b=A0itgrYI;
	dmarc=none;
	spf=pass (imf13.hostedemail.com: domain of torvalds@linuxfoundation.org designates 209.85.208.47 as permitted sender) smtp.mailfrom=torvalds@linuxfoundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797437618;
	b=5lEQI6T8k3eL+6Yc9oKDXAI397mtlfooy7Lyg5+AcfZny/Q4N7uSoD0QQeaHkZJQeqWAsl
	KgxiFQRf0F8e/p2iWFSNnIwh6Mv0LSzVByM+RIzmoY10rGeebYenUBjT+dvElyKV8wa6Wq
	F+h4dMUO9xGYoVe3deKD3g9784i84+c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797437618;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=75hSy7FMo/G0jPtGXjoiGtYtCrRD9nfrWMyWSHSUrQo=;
	b=F85r37sgceAOvIBCctln5qR4xmWF4UdW1TOFlHi9x0MqqNtwDZIlm/AxInZDtgwCXnXyno
	X0hP2iWZGUSVApmQJXBuDqYAI9QJdFo/nQe58S2fAjTtQaNLOdqD6Z1p2b9oS6/GDPs7/V
	D7vHmA3HLwIUg1m67YJCTOyOcUDNFvY=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=google header.b=A0itgrYI;
	dmarc=none;
	spf=pass (imf13.hostedemail.com: domain of torvalds@linuxfoundation.org designates 209.85.208.47 as permitted sender) smtp.mailfrom=torvalds@linuxfoundation.org
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso325246a12.1
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 08:13:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797437617; x=1798042417; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=75hSy7FMo/G0jPtGXjoiGtYtCrRD9nfrWMyWSHSUrQo=;
        b=A0itgrYIOGucCVWkYhVtqF+aCyBoEwEGNU968o00UUr+Q9VFwCcjRMhIOYULdF8QIS
         f4AAWH2h56iymeLezkTaEYIQ/9d3iyXOj9qw82RSeXQpf/pIKP7/6efa09ZVbVqrLy2c
         C0eHMcVnpWPe6kiiKvj2XbMSILOolDwmNExr8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437617; x=1798042417;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=75hSy7FMo/G0jPtGXjoiGtYtCrRD9nfrWMyWSHSUrQo=;
        b=GvSjSt+sxUTWBIFpWnOg5S60YcQQRG9X4nYPouL+TiYaG74fE3KHAr/YXPZPDaAGcd
         VV3fqz8UMMLVd2N0/6PDadqgAvazK7pt0ouaSC462P8l6/VW1lSqXwklZKeGlg3+E9Wp
         F71HPnFEduAFOaQBk5pHLAiU5a0i48NBZoKqCpf1L4sjdUOrAOhKqkz+yMn1IYVGnQb3
         wh+TqzQK9U0VirWfAeGZJENxE56VoBKPjSSWNH6aie9kCj7QPKebBjlheYT7jooA9owW
         KBrGY6RFW6BClMmyBrthkEmTQ5q7s4qdL80f7YYQUkpd04A4vaNGju+fT7Frvgj0RDc7
         yZMA==
X-Forwarded-Encrypted: i=1; AL+hErGCkl5zU35EVxOTOfnEHomOg85l9kFk/UNOXk1F0tE04DBQw2miZv5JwEyd4PRK0xbnM2PnwnF5cg==@kvack.org
X-Gm-Message-State: AB4q+uFz97Ria/1UxfE5rTgQwzYd74tAjr7Pym9l6qvX7c9pY5ypvLME
	J7C4ViTn+611emBn3/H0msmBNU4nbhEvrISxcbUoBHtdla7llvljJ3tEZsZFByp73Qr8EalSYiK
	hI64Bb1o=
X-Gm-Gg: AZFdTZfiQz4wOfTV2TdExBOjzcvds7upPYcIOxIWB6lXTZfkNpyqu5s6OUhJYIGp8WO
	vpTKsozsbQdAXzdD+ROMaIOJ8N45Wh5Zino9GhqlHRrUEuxC+uEr7w5EtX6+9UIG1K1SP2Atqa3
	c35LLlQChyljki8JyjeHkdUbAn1lzQiWwtxAIFFKSnxnm/gmCrMP1dnmMGDBj3HSMmPWZ1O3k6v
	EG0QwnpECq0qDkqTRkgsXFWidJAfCrgQgziZj8Og38POdjaAihzidx30JhVORHDQTgNOgNGFRRt
	TfKVSiEoOpg8dBldLKuNQAfkUkqeqXQLy0KNN9qO8+ATz/6UEm0QL9UNEqWjhOPCxRZ+cMg/8yo
	r+xrvxGXWRcI72s2+pUpc/tf/D9nx8yvavVxSim3ciiEFSMuodr16K7IjqpZtrpY9vU10pKMCQz
	Jn1A1toWoKlIl7Trp1C1i0K35yXGx943DcJCZ6EmiEzFAWHDuKkj86g27I9IagQBoMrBdP2DxZZ
	AGDsu0zb40s/7/Hhkqtklq38FHoXOzR+LWiEbJtu/IO9S5vUTt0W+CSx+iw6DVEcTlVN8b3VvS0
	/rHljR5Hm1bJBUuzSs3fsc5HXPU7szzbTcS5UyuaNpslc5SzoxcUSRwsTTqy6MDMA1VMuBuUwLs
	Cn85JHPgvdl/6lueFPKiOwP6g
X-Received: by 2002:a05:6402:1f0a:b0:6bc:9242:fa70 with SMTP id 4fb4d7f45d1cf-6ca9268c8aamr311306a12.15.1797437616452;
        Wed, 16 Dec 2026 08:13:36 -0800 (PST)
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com. [209.85.218.49])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b28470sm1965066a12.19.2026.12.16.08.13.35
        for <linux-mm@kvack.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 08:13:35 -0800 (PST)
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5588e01920so39122066b.0
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 08:13:35 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF0y8/6HKcghzEu0pooMu+dKO4jNfKcLHZZyDi/aO6/4uTpoMSF1Gpu+aW4WPmhERj4m9WD/8QuFA==@kvack.org
X-Received: by 2002:a17:907:3e25:b0:c52:7629:a9b3 with SMTP id
 a640c23a62f3a-c5691ae254fmr32642266b.25.1797437614863; Wed, 16 Dec 2026
 08:13:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com>
 <20261214-relikt-mahlt-entzug-3b9aa0297eaf@brauner> <CAHk-=whAPMSs+1E=q4YWuek9JNNgh-ECNT3uV_dve9BuKetqaA@mail.gmail.com>
 <20261214-privat-gepard-beunruhigen-2b625f5924da@brauner> <CAHk-=whxFoJnzA8hTBxYnJ6DAQFz65JjunYQQe1r-rCTyJQzcg@mail.gmail.com>
 <20261215-viermal-tonfolgen-wertbrief-c74089a9b28a@brauner>
 <CAHk-=wiga0c0GSkx4ZEGN86BT=aE-83K9Pyy+u-==MavJuhPtQ@mail.gmail.com>
 <20261215-degradieren-barrikaden-beflissen-1e23cab20140@brauner> <20261216-verbal-kakao-unbefangen-d31537778a62@brauner>
In-Reply-To: <20261216-verbal-kakao-unbefangen-d31537778a62@brauner>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Wed, 16 Dec 2026 08:13:18 -0800
X-Gmail-Original-Message-ID: <CAHk-=wgtQ26wYC8UR2Nd9+C0O16r4Z0Pzbat7kg-MiKnCARvmg@mail.gmail.com>
X-Gm-Features: Aa3M54ojvjAn1nTdVssKOJCjWgulIIGJNQA0YC4CZs8e_JdOIO6txFkY2SB5EqQ
Message-ID: <CAHk-=wgtQ26wYC8UR2Nd9+C0O16r4Z0Pzbat7kg-MiKnCARvmg@mail.gmail.com>
Subject: Re: [PATCH RFC 00/10] lockdep: don't allow page faults under marked locks
To: Christian Brauner <brauner@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	Josef Bacik <josef@toxicpanda.com>, Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, 
	Thomas Gleixner <tglx@kernel.org>, x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-mm@kvack.org, 
	linux-rt-devel@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Alexander Viro <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Queue-Id: 7940720004
X-Stat-Signature: i75khu6fmadaztawn38it17echi8r5xx
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797437618-825575
X-HE-Meta: U2FsdGVkX18BaLW1aaJIQrKdlENoET7QZ8Ol09C32uF8Mt+WgoJlwEuIFI3Z62rzJeEKZQn5JU4ER0BJAV7HSgFBkdnbpr4xUpbcS6MV/cmhZ/o/dr9gTGcnvIlcNSIt/J0cbhVEG4zccOHeIhGKv39HIpy6YURbZ3KpBVSB71CDdCwTeS6ZpG3/ZrFDyeSC0nPiwr3ptkQpTFUdb1IkX9hZP1JAb/fNx/4uzcmFQjOvOXDL2PvwVHk08DiSsVE4qLSBLXEx5lzhqxxTExCn7MDsR6e3tUXMDnNdtkJvUFGWU1X5AUcCx9lXnyc+ikoM2z9XG/vq8RSw65dUqXDY1VcU12mtJP/cIAVx3u73JA2j5RNYexamZ3H8DubxMNsJhBQ7QRZkK72ZpGxYa94xMGbgH+pZprWv9drOtLy0Dv4zLz9qtZa+AS3RK3xUJuSqXPjFPsQGLKnQjFos0dW/rVeYXtVi/a6KMzabteOw9pX8t6Tdb9ujudjjJekoLQHsbS8pRwzXFEW4LYtUXTHRMzuq/IycUpXNhQ3RKxmPIjVm+JKsyhJO3px1Ek3ritFx4++XtOK7ZbPIjwavSMuPNav91ej1jy9WpZCP7pRu6/MdsxinY1Q6kv+1VSzf8Ia2ugzN65/0Cp2u/EpsHGqF6M6DEbTgT81rtaIipMickDzgIATHSk5Xjg/ivMIzhbU35LtHEpOOtnPS+U+Db1ewZLbLPhOQN6cbtp7SUcBCml5H/erZG1F121if3Ypm0OCBMv81xso36zrqx/kI0XGdw4h/8Ahh/rVu+lBkTiB3Dt3TqIPFrB03sxHG3q0Lg8xoOQpe0Sk+dcDIpakM59KSqufPwGiQTEveSen1ZERmxUt2ZytLWnShgldn/04COZW84528uus94RDpTCfYjCUMafuT30LQ78Ff91mkUYIUZfWoF5s+JMvlMm7yXTcMUiWVjHbT20EwIISQStpL6zq
 QxMDG8bQ
 wXlXP9PN02If/9gCAYyUR6zcUUkrjzeKsF20IXv3WSeU2ElSA/dVZli+rAePUKbr8QFPobqhaqGiU6Lt+d9cusEEXJZ+nOlGaZVwNuoJ9mbLz+CX5EfOnMqhMVQ4hh5S79aonnjORY3Gh0FyVY9VxK9VkL8bh1YFjpPGgUehFK0R6osM0r0K2i5KdU3uH2LrC5giCbKKpb0ddaZY2IWcf81LyYMILUYmsMKkCQueAFDcoVKZ537U+nzK4dxFHYPl6RuQ8p617I7neH1stVJ3BFlvwqfiSVb4NiuFwfSzhs5CxGUsZqqAu4UNsn4HcCp00HwmRKiVIqY/YZx8oEiIOcO3hgDkeMJIjv6zh/oQ2hx62phsxVVGffcsb2yA3AhXPJZpflPHFyd4e+U7PCKa/eOO4kJ5RGA3oXme+ST1XPXY9gSuKqhS4rwNY/SRy1LD8/fa58b6kGV8XfRmZK4K9syZUFw3uRVTKjzWr0+lFL8S9DMw2izoFzhDATuoxH97pNZj8LlrkDc3TE7KoTakyIo6UZS6iQTWjtVO1tHOe/BvcS+u+1OLWHC+AuWBhJwSv0I3ULgsFUjEl6m8h15bqdErrwtOpvHS2z8Rb+GmuKWwEEtT5B1t+hHN/OZ5IjMxi9rR40Lnq9dzn13Fi36tTTFKjwYeAh1hct+ODBPlaMm/d3sICyzpBFr5qO34ayTnT04Ru4FRaK7+Z6vsfAi1cK8pRYpq+x4crQ8I9G0+uNY62Z+QSTAiAc0nGXg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026 at 08:07, Christian Brauner <brauner@kernel.org> wrote:
>
> Fwiw, I've PoCed another approach that allows us to catch this at
> compile time using clang 23's context analysis. It's quite obviously
> limited to one compiler right now and a rather new one at that but it
> does catch it during compilation which I find quite appealing.

Ack. This looks sane to me.

              Linus

