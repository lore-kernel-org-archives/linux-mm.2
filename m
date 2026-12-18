Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D0138606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 11:16:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=dy9GStid
Received: by kanga.kvack.org (Postfix)
	id 5A1DF6B05C7; Fri, 18 Dec 2026 06:16:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5792B6B05C8; Fri, 18 Dec 2026 06:16:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4906B6B05CC; Fri, 18 Dec 2026 06:16:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 2253D6B05C7
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 06:16:17 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id ABB371C4045
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 11:16:11 +0000 (UTC)
X-FDA: 85556849742.16.3876D5E
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	by imf17.hostedemail.com (Postfix) with ESMTP id C056D40013
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 11:16:09 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.s=20260707 header.b=dy9GStid;
	spf=none (imf17.hostedemail.com: domain of matt@readmodwrite.com has no SPF policy when checking 209.85.128.46) smtp.mailfrom=matt@readmodwrite.com;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797592569;
	b=N+IrxPcC2DLnnNu38UDYkyCP/GJemG4s9VTVdUzQPSTJMraINcLcSUFZebwFbWVKA+ZJDK
	ZrvAKuVd/twCuZ045iM1Q4Em+KRHCKgxgfZF5qGz1IuoQDTM80lL5ifnmNIglwbLEBvzeK
	3x82LFXZ3sGifxzUqQxVqRI59qplQMw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797592569;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EHNBPjH/8bvoEwO4R11aKdrqfgMBnKq5wQNiTWhZuYQ=;
	b=pP8Pwnz1Bf4VFee3HlYVDXTCgDsvQdAuhLtUl4omZOmqp5GywjodH80nzMwMOW0t+nXOUh
	tCYpBK5xocMFjdfpG4axMBRubmETBtXCebhLVKgxtDQ2XXDU04J+XJp/bystBO/zpg6t5e
	3SQ0iWWcGScIXb36tkEuLc+H/oyT264=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.s=20260707 header.b=dy9GStid;
	spf=none (imf17.hostedemail.com: domain of matt@readmodwrite.com has no SPF policy when checking 209.85.128.46) smtp.mailfrom=matt@readmodwrite.com;
	dmarc=none
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso4593245e9.0
        for <linux-mm@kvack.org>; Fri, 18 Dec 2026 03:16:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1797592568; x=1798197368; darn=kvack.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EHNBPjH/8bvoEwO4R11aKdrqfgMBnKq5wQNiTWhZuYQ=;
        b=dy9GStidKJ0QEIMNcKV1GSHmhTe4PJa/MQ2T478LUnNRGfy7Pyf6a5kt5d1pdRGqEy
         njwFY5Ytu/UKHaoqiCRMd4hFG586VzJNf5FbLuTJNVjpowqwqlfdaw+iGTrsIjEGFCqH
         SkIKZ5Im7KDsxAPLa9n67MRhE5/EBukRaADWjosjRSylxZqxD12f93IEEuSU9ZMsr/sW
         hpclu1Gojqb0qRRTCTZM9fhhYwh/76ktHfDXuxD+SHK/lYRKAx7OOy8j9HvNQ1Lfw7bg
         3AQAj+PseiKJ+VXQwc0XG9XQ8NS1H0EecQF0UQItaxyobWXtF/pFLeunSlD15tuyKEdu
         nmQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592568; x=1798197368;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=EHNBPjH/8bvoEwO4R11aKdrqfgMBnKq5wQNiTWhZuYQ=;
        b=HaIx9Dt4n9nhdv2eooToBJxchFJZKDya/pQes4+q5+n3C/mQFh95dousNQCMwWlBu9
         wYTaWnQ79uGR2CyKGIGNCLTxXDhgFdsLabCSwWIH9+sbXVPKacTvfQPkmI6o48cEPxXb
         PCJYFtdebkDpR7C/z4IqaAbYA/3qtcmBmjMg8U3pZduFOego24Wnf9c4uIevF8RfgVzg
         XfXnmQYQNwohINfzXot+3hrGtA6kkGGSPDZnWRkHL9bUAC0k2ZrpoT8xiOVbXr2ufOwO
         6y7W/COs5Nji3SMzTPuZtXGU20XhTDIXiw7BhhmoQdXke43Kbx0in4tF4MxyJLU2Vvu2
         1ffQ==
X-Forwarded-Encrypted: i=1; AL+hErFcuwGF+Ux3SWyQxmY0/3zz0R4jBWXIMQa9n+97Aszbb9+9gTeUAXfdK/X34Zkxxk5imha00Yv/OA==@kvack.org
X-Gm-Message-State: AB4q+uEXyYFjsfTuJCor4aVOc2dUU38yOtXjF4fXDKQV9W+bNfbljxSR
	G+h3G8gpP+dejKbfufvP9u3rLOzM8AMRaeYS7FZ7avNOjjRwiyIDA6buVPPWQo6v0e0=
X-Gm-Gg: AZFdTZeDnUlRJajzhYvhHYTQda510k8Jry5VzCrVcGc7+T1WbnJX5BErpYZfhAaCRYu
	dW7cpiTFEBHYWZ96K/k8kZreGTXBlW1IokSqlofr4shZDCIOzlpOtXSr1ZolhVqGDx+wbkl8PYo
	app/3CUUjV0b6VkXvTAmsY63I4WRk+eBVWK5B4tStFWAiJs3nbTxPDEx31Gj22TxAvyp9nqyhRc
	+oTW/n6hfC3Xm9MOy8pOuui2dL6C68P9hYGfOpkUIql6vczvu4t8nO+v48Tq92VnR8UBfpKgGqZ
	mr1Wg5wgLmJSF3kFyAopF1eBHcANm7bk3UJV9r4RFZJP2h+LnPZ6K/r9tPmhRzZMUWgkhQ0VXCZ
	o0V2eb+tTb7S+vUL+mcczSPQngpqvPDcIbf2pteRiqBpEHDVa1xX2p/aC58SwPl0CUIAhLiY+om
	RGyg1QRXFLwZ519Sv90dc3beBHdZzkZd1mLofwgK/n3/YU9U3/wGK4ylyO2UBOM3PH1aY8AGEmS
	Z9F1GalfEqpuIDsWjcVess3MghH1HTtStUELrXndkwmlOj4/LGJ+PXf2Y9ybUjESLd+tTbVBQ9k
	yh9CeexhcKaEHjPUansIdPkZ8SlAvaAfbAxqKnXbmN588M3aRAhZ/cM7
X-Received: by 2002:a05:600c:a301:b0:4bd:8fa0:17f3 with SMTP id 5b1f17b1804b1-4bd9902323cmr115357495e9.17.1797592567642;
        Fri, 18 Dec 2026 03:16:07 -0800 (PST)
Received: from localhost ([2a09:bac6:37aa:ebe::178:1e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecab643c23sm7763819f8f.12.2026.12.18.03.16.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:16:06 -0800 (PST)
Date: Fri, 18 Dec 2026 11:16:05 +0000
From: Matt Fleming <matt@readmodwrite.com>
To: Alexander Potapenko <glider@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Marco Elver <elver@google.com>, Andrey Konovalov <andreyknvl@gmail.com>, 
	Dmitry Vyukov <dvyukov@google.com>, Oscar Salvador <osalvador@suse.de>, 
	Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, 
	Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Catalin Marinas <catalin.marinas@arm.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Jani Nikula <jani.nikula@intel.com>, 
	Jan Kiszka <jan.kiszka@siemens.com>, Kieran Bingham <kbingham@kernel.org>, 
	Omar Sandoval <osandov@osandov.com>, Caleb Kan <calebkan1106@gmail.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, kasan-dev@googlegroups.com, dri-devel@lists.freedesktop.org, 
	kernel-team@cloudflare.com
Subject: Re: [PATCH v5 08/10] stackdepot: Remove stack_depot_fetch()
Message-ID: <ayUV3AZzXCac6Wzh@mfleming-Dell-Pro-Max-14-Premium-MA14250>
References: <20261207133807.3175503-1-matt@readmodwrite.com>
 <20261207133807.3175503-9-matt@readmodwrite.com>
 <CAG_fn=X_Y1B9Te8AftBi678xYxFphs+R9xoEXQMWOGdOT2Gi0w@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAG_fn=X_Y1B9Te8AftBi678xYxFphs+R9xoEXQMWOGdOT2Gi0w@mail.gmail.com>
X-Stat-Signature: ajfo3hq9khitwewmzefng4f8y3uzk4jn
X-Rspam-User:
X-Rspamd-Queue-Id: C056D40013
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797592569-219867
X-HE-Meta: U2FsdGVkX199J3CYUqPOCnAUAFlRO1g8EH3JNK84dOsSL4BjVihc0ZDss3Hkg0/3H56TgoF1b1Xgj/dsddtcYZ9Cqw2nehnbrLSpglzP8Ja0y3ltd3WYAeIsDMQUDhMVPbZRAan1GqvIlYmXQlEd2tIIgMlbi7IM0glNVV5kn7XXW9faj+CA1l25ZnRhrjUD2ULriNMa872CAvsHfBSsFlu61Ht8FcKL3+8iQfg0Ixw5jmF5C2xamBjaoycsYcsNdDLKoDx6tuf4RiPOWXmguxHc0QUc81ah4p/KqCz4yhSWt0B9FRRUZlAcWDAYXlNN5HHOR0+7c8830moT1bTj2tF2aCWSoWmJQoqTGVBIUvFW/fMCXw3fP0BoBCSrx5bSDUhbhdwLwXBfmpeklCZ+69TJ+ctgabQdZvpJGVGLte7giA1CmCkPM9eeUkyfCqNiSh0A4+IQtNbdtCk55WgsQZZUUgBvugD8Yifn0THGMlpUtSOpQKgoV5vkZ8xucX6T0ABMQKw4/eHMpaxIui1/DgEjyqPP8SxjXgJUViCEyXKe+22bM8njOAZJKcuqnxLSlyqHuhw2us84zZfY++yo2SrC2FfGFjW8dH/9nw5pF1Pex7B0Fiu9Vb+hgx5w9dUP0+707Cwjk2MeBg8mtUQJiOqI62rr4YaJ06ydbMSJiCk087vO4MX7+reslGrESHkW6ZkWVi8NVN7qgKpXBvRdrlM0DSEOakzNYMDlQcHXvc5Lz73WgZ+U19ZPh6RFmFOQHeiPazL/utPJNzskbhXxuCqO8+84vcl6BpT+On1Z3bOW676f80PV9ZCLcJQWH4lzLMSfI5XlNrhMOnJnO8R3qBdRTYX+dLSTQwaYuwahMteNJ/wLdaF3rhBgdh5aCxnNXctSbr9h1kaYp9WvUL5djzdpe8f4Kj74cOSA4z4CIVH88gWbiy4xS4rJGbb2ioGGQdkE2E/60lXZpm2OxQy
 9C6vZEJN
 +91ZHJrx4zjnrbfeOYy4NMEswsJQadzsh2XQsllFO2LJR0xsxH3dSf21iG723QWm2TqnXxuASSWAXQkX/ozbAcT12CTz3pZpvQfrqGibo0RqHPO+YTxJEcZZHR8dooSeMwyKI9QIgM1KzVNjQpjqbdg73a2R9uUhja8y0UyYXgkrkTpz98G9hWcKKuOSo34U99+b4Q/0DPKez4HaNRxqLLQnQxvsIHmu27hwpaRnxnjmv7oVjTgdzlT0waJLCvQqDkkK083UAuvzuze9SXwCke0Gf7j1YYg6L0q6GuiwjcWJNdC/M/mcGELHyPaOaJL3LIzkSDkKMYsMBlAaIv9MVA4ptBPM3axqU5okNajJr+eNPV08JRrOznQbt2RUVVV/miD/OIo1zbo+KfEF9+aSWOwW4fqrByj1ZcCJ5mgnn7X5SFJIDXrFgLGVseHA2IIdHy1zFn6A7LgkyEbOj/QTyeBkdnRZGfA5/7o7bubeBuYbrEjXJmL/iWyBELoQ8hVoVF9LWjiVcLGYpjlTpMacR2G46w4nsAnNrOq9533aqkHOXjGeQIpNI3s+mCITX3ZHmRSjp+aR6pDqiQzD2mx7PQRIdzjxUKH8SSsQi7f0DIrHOOjFgdPYfVou/hnllTOWNdn6DEo0Iz0rA6nIG9ZKRHKhBXuTR5FP9OxGEDDAfYGbJ8AkbBv0msPJddj44IRHAp6Y4SO+dO8Goo8yQ5GomhJ/fM9Qc4dAp/mHOONWl0/0X53aXX3iTw1dmqcogzJYKX9X8q3bI6G4D0jzGZRYmZRbFUoDISwm5T4CaI1ut0HsGptSCosL5Rcgy4wPPNZWEn9ef1goZyPa3YBziKK6vhhDc0Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 03:25:06PM +0100, Alexander Potapenko wrote:
> On Mon, Dec 7, 2026 at 2:38 PM Matt Fleming <matt@readmodwrite.com> wrote:
> >
> > From: Matt Fleming <mfleming@cloudflare.com>
> >
> > All callers now use stack_depot_fetch_into(), stack_depot_print() or
> > stack_depot_snprint(). stack_depot_fetch() hands out a pointer into
> > depot storage, which leaks how frames are stored internally by
> > stackdepot. This will be undesirable when compressed frame support
> > lands in a later patch.
> 
> The stackdepot changes look good to me.
 
Thanks for the review!

> >
> > Add a KUnit test that stack_depot_snprint() output and return value
> > match stack_trace_snprint(), including truncation.
> 
> Sashiko's finding below makes sense, please consider fixing it.
> 
> >
> > Signed-off-by: Matt Fleming <mfleming@cloudflare.com>
> 
> 
> With that KUnit fix:
> 
> Reviewed-by: Alexander Potapenko <glider@google.com>

Thanks, will fix the sashiko finding in v6.

