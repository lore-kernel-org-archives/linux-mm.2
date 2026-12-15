Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F08AB606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 14:35:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AgKrzSGX
Received: by kanga.kvack.org (Postfix)
	id 13E016B05B9; Tue, 15 Dec 2026 09:35:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0C7786B05BB; Tue, 15 Dec 2026 09:35:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ED1AC6B05BC; Tue, 15 Dec 2026 09:35:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id C403F6B05B9
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 09:35:24 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 5EDFC1206FD
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:35:24 +0000 (UTC)
X-FDA: 85546465368.01.8A76CC9
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	by imf02.hostedemail.com (Postfix) with ESMTP id 67FF480017
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:35:22 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=AgKrzSGX;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf02.hostedemail.com: domain of glider@google.com designates 74.125.82.47 as permitted sender) smtp.mailfrom=glider@google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797345322;
	b=fWhNHiTcjYf3WwriId7SFgk+ya+iQUtAsAJNt8IFl8wfq7hahXfta08EOkWXps+9acMklW
	k4rNjBNuj6HUJbwYc1vwAy67QjXygmdj8tlquAfFoXYzQMKPD9NCg+PLWV5vf9NtHyG2u0
	LLSjflYsHeB0kDx9ecpQpPEhWeYJEME=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797345322;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+AEoK2Gm0GbSXVgVjZxrwiKSEybcNxQhf5mqdkUFxJk=;
	b=LRRsVHs1gic2Lo8c7pQ04ouJK6fMiB3/mIkhG0abfuM1WerIpostJ6noi2AgvxPGFS4i6z
	quJNXhSI0C4ruAvH4CVASIYjtGXKH1R8aLFXryi6Cv3+Jlba/rGUfCEJ7EVZnPyK1fnaT/
	boNkdTRVpHFwB9oqZdVErOlZWrpcDPs=
ARC-Authentication-Results: i=2;
	imf02.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=AgKrzSGX;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf02.hostedemail.com: domain of glider@google.com designates 74.125.82.47 as permitted sender) smtp.mailfrom=glider@google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b6202bd026so356094c88.0
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 06:35:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797345321; cv=none;
        d=google.com; s=arc-20260327;
        b=Y/Zq/BbfeIzgcGPbo0w5q6+7oOYMEdt9otXeImPY3KcZD7W5cKCuUtQTcsfk8cdyVI
         8IJILi23pcsh7J31bFi3Ln4hllM4DpWCNLjGiOcpHogUdptHgA0DoyXDz8oODkKlxfsf
         HK91YplTN7T+PTHFcpIVFz0tfs0DoJ595JujWO7opisZPc6uSGSFYIJ4qgfgPSM04RSQ
         RHA5AqUReDAGpm7ASSn+y0DBQAPsCVKxuhy7dA/X5Fy/pbbeUe67NjpA4nd2Kwp7s1vJ
         LaJHnPa9M1RMm7uc5by5RCYom8b1zgye2f8u5I+2wtp+Zae0evRq5HiI1irFTIE3uytg
         ls3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+AEoK2Gm0GbSXVgVjZxrwiKSEybcNxQhf5mqdkUFxJk=;
        fh=jcXfAPhZRgPKW3S9AxG04b36V9QJfy0QmmTafRSAW9E=;
        b=VaaBt/vtPc228NWbcYohKxmY+QOHgOwfUD+fW/o0VTBaAxsQ3qU8VElia/yh7U2pQo
         mG6qZvUNHcbdXl4zeMYUZlQdKXGNg05gyvmIOLvZaRivjGyKbMRj5U9wBDqdYuwnUYQv
         pWSZz3yx7Hgr3jMCuI9axxec7KwbJfiom9EEWfwxa2ZCrTFH/2VlkbqjqNTB/VmXn8Vu
         F2todedvqltQFq6H0y6FvsvId6yy8N+rIzxjgFPOpbbab6sh9jhxlZdLgB3qE2M/Xl8M
         cLvJd4IB2SoJLoQeN7w+6mhlBVfbNIm+ViLWtuhs8/SRd6BlYyEix2Hfe10Rv+UT7xZ1
         w3tw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797345321; x=1797950121; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+AEoK2Gm0GbSXVgVjZxrwiKSEybcNxQhf5mqdkUFxJk=;
        b=AgKrzSGXvK5TyGKOb2lq0H8hGfJVkAcKtDPSGYhInNQD9GNXuaA/EVEPmkcJnU7t58
         DkZoUuMhfMnYY7klTzuWc2/SQq+P+/vwC2izFBU+rWlLKD0/Z/hbygYHqVKQf30gzY7C
         8AA2/kCS0cDTona6c1f5tZH8zZLlUG1/bNl4QtZMrFZ8M8lajmuGG1EutXa0ZE+Tzy+G
         LMkp9TiJFDEqzmFi9tkHhSneu+/cMEYZbwHVHmGd0Iouy5vo4C0EXgbi/l4MAqHlLYe7
         8Scr2d1QBpJIq6cBNoUqb5EDmm4SzToz1E5L92sZJF2p6F8XEnSEfcouPer+BhjbvT7y
         dezA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345321; x=1797950121;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+AEoK2Gm0GbSXVgVjZxrwiKSEybcNxQhf5mqdkUFxJk=;
        b=TWuw4ICDBzhEjjMRDDXJK8bUgTG8ihVe+7Xo75AuhGHlUIPetySgJEvlzvtn261oRO
         vXRaWn7LGAqNsGNe9bspTna06IjtyHtyCe3Ss4qcJZ3faeYz09+6dw/dKZ1YIuMz9tSt
         2wzVmA2m3NhCUBjbWlkK1q8HUOJfMh+uT+fMwV4Nnxqu4AgHTZno+ug+M8oDUXOildcY
         nN/KURT0ctwFr8/oUgfRcQx818k8Li5uDfg6Dif7pIHvd3Ah9Pz1TZgWtm0Yuc5o65ps
         XdRwwJqo7sjkydahjfPn7PRYRmcMp54NFFjIx9nylVtRSWarhQfwR3o0GtzG6Qoa/ODX
         oK8g==
X-Forwarded-Encrypted: i=1; AL+hErGAxwdQ75RZsw07zFDDAY2MYTExavmpSFh8dPixQ+PgVV2Ole0wGnI07d4okvdobT30uNpJH29gAw==@kvack.org
X-Gm-Message-State: AB4q+uE3TLo+d26eQfBV1xnikVhij0tncEZlt5OgrCLSUaDIhAcBRKof
	uaTN0lHHUEA5aP8BqKnixjVZVBgTPu1WhiOPLE2fywNTBzYx9vKGfURaZadrHQKYSHJ4kt9GGp+
	mJnxc6seRwDuaO1dMr/51jUgtyI12VhxvMTj8ZpDD
X-Gm-Gg: AZFdTZfCNY+CBTF2AV8eo20Gn8ZkBbslsqwczY0LMUda3SHS5/lJbjK0rmqYV4aAPKK
	XKCYy+tSflURB/syLhIRvWr1dKKj2pjAibx8lXH/SR70k0CzL0xPVMq2/4A+w/GTterGbHp/6rO
	uK21DqEuYtkhebHPfSStNgIsjwsOZ22q7sRJ7qb72wPXng1krNQcf9LACQM2xfArXijoRQCe9B0
	9HWMfuoB7nmtwhIdSJ4RtXM5Zr5Zqb6ibwxKPGXrjiOa5XT6eS6k/EbFIbTXRCWlrDLoeyA/Pub
	AOHPtzJW0ldvE4HJsd5QEG0UD3tIxtwqdkRxbg69LqOMouFGbHi1xhqAOXLhxZ7eSjmAU3GqN9Z
	ehChLuGQDmDpOCB/3nk2x2rj+ZTXsujAknLdbVmqSnAx62r/uKkkT8y5XRo7XlKf4dztuHRcYq3
	soRcd+h+HjFxeH
X-Received: by 2002:a05:701b:430a:b0:1b6:1917:4c98 with SMTP id
 a92af1059eb24-1b7860037f6mr1799693c88.11.1797345320265; Tue, 15 Dec 2026
 06:35:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207133807.3175503-1-matt@readmodwrite.com> <20261207133807.3175503-3-matt@readmodwrite.com>
In-Reply-To: <20261207133807.3175503-3-matt@readmodwrite.com>
From: Alexander Potapenko <glider@google.com>
Date: Tue, 15 Dec 2026 15:34:43 +0100
X-Gm-Features: Aa3M54phCh2u7D2sTbK8r9j_9ZT7UdCaf1jEEckiyYyyfOsp51MMxqszJKj2Shc
Message-ID: <CAG_fn=U+4jFkDWbr5bcY3vUCR=VetGF+wdFSTd+yvoUNoPxARA@mail.gmail.com>
Subject: Re: [PATCH v5 02/10] stackdepot: add caller-owned stack trace fetching
To: Matt Fleming <matt@readmodwrite.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Marco Elver <elver@google.com>, 
	Andrey Konovalov <andreyknvl@gmail.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Oscar Salvador <osalvador@suse.de>, Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Catalin Marinas <catalin.marinas@arm.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Jani Nikula <jani.nikula@intel.com>, Jan Kiszka <jan.kiszka@siemens.com>, 
	Kieran Bingham <kbingham@kernel.org>, Omar Sandoval <osandov@osandov.com>, 
	Caleb Kan <calebkan1106@gmail.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	kasan-dev@googlegroups.com, dri-devel@lists.freedesktop.org, 
	kernel-team@cloudflare.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 67FF480017
X-Rspam-User:
X-Stat-Signature: afoczw198brdej97p5r94fawg95uij48
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797345322-540546
X-HE-Meta: U2FsdGVkX18MD5OJ4ksbFIwGFElOXX5xRRMrXp4FAaP94zsbJ1ONCIj/WJlcoTSksdAOcJ2iJdE8eTcaXtcLXf4Q6AmATw7ofXjR9tmGcuxH8WguEji9XnrTkxDk2IAk196uw3PP4EIiab1OjdGRDX8rWqFW8ERdozjRHqRwDXXelnhEh3n3LP2+0scKjVFYRnmcQ4VAeqZ3qnee38iKGkgQ0TTVZuFNqP0baVSLeMTjJD+PeWxqFMKK5KQHUpqcRHnSCvIs4JBIz6LcOKv7uYN5qKIoFymiQTBTVufi16KxJpplHdFXg0M+02LBW7VQu5vo7o/fBbIG1Dypv5ZL8+GFzylOj3koHjOF3meuxCJUqDQvIYHuDnX+geH9r28W2HL785gLXf54oGFOjyrPeDEQ6h+yCD3Gu9A0dj092qVMkt8CkQgAhXTJFZy4tP5ikGasb2tM5TJZBn6TYx56oX1bnfoWfwpMjSVXPL7PPhUyVFk8OeSzQZQFQBq9NN3wgE2DDGVU6kxSdatE8KCQS6hoR1fV7O5p6vM42obSbSUnW1eZBaqGCKPz5+okKDLDpZ5+dFHGxw5db46R9biTC8oW+vchB1hnYEWJne2mPCHYPAuXZbXHCpTiw5JrIukVgj8rL5LF1/EhxAYFtmslA8gu6P2ptrf8+M/Rh2ToQz5lNaK0goosrUdxsa6kJpxRUU9952Qp/KRTNI61zIYossWFl7dldJJQi2MGkKclcRHx5fHMWTZGkJ69EaRUnjOg9TwZTBRIoLxizTOcPy6ZVKMP/qf0oU88yI+Ix9kv3xJ+2T5MvUFAUC/YtGDQ/HWphKFFXvxTC7XEOwqERZqOoxxPK17IPjgORbXlia4IHTS4MA8qOyI1r8WUDgyMkYEeMg0N1lOJ6KcL3cLKAmGg/F6DOXWTVHuW/ea38RC0wFzJGxpss0VFFDxU71q+tFTFaoiU0LflxJSc/wA7DbF
 KMaec0Nv
 I3STZEEmHYZnRKfHyNN6OcNEwOqY6UiN/T9AfCu/9mM/fpAoUENpPgkLpsk6aWpFM+fUGv/dF4lmh86h1KQp8U4u3SCQfFMyZfPCKS3i4kSYKh8gCOD0EFNREiKQU6ZWDXtIAVhr4Te28RE7DzYqCEEHTkdJUtuSafzudr+EKssZgx6AX/gSgv3yeH7Ipjs+w964J/edqYInU2PSBuu4rAN5hSCVIh+kcGI1f3TlRP9FudlmIpRq9MCte1FEfCvod8oCl3KvI9U5dJgwoo88lb3k4FGVE5BFAHtZ1Orc42Qjx4E/hDicUICamsTekaBe4c34OVyn+qAyygaPtaOcOEqJIm6VWa/nXovh3fh+INfN6mXNWabyQFmhZSnwf0pXf7eP7KmU13h2zL0vu6c3A7FKCkJnXmF4ng5Kx3JG1TE755Xp8r/mzbVyox5Q6IRGVFk6GlNLrb3X+tmvZvrBHFyAaoO3KSp9ItxoKeFd2n7Oa85tOBbxNMJ3qNP4ml34Yl7CvYLpnjOgrNvArYqjeutrHIpyQXHV0ejdI+5k+Aky4+anVTogAKW8Yug==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 7, 2026 at 2:38=E2=80=AFPM Matt Fleming <matt@readmodwrite.com>=
 wrote:
>
> From: Caleb Kan <ckan@cloudflare.com>
>
> stack_depot_fetch() returns a pointer to contiguous storage owned by stac=
k
> depot. That cannot work once a later patch stores compressed frames, so
> callers need an interface that copies the trace.
>
> Add stack_depot_fetch_into() to copy a complete trace into caller-owned
> storage. Leave the destination unchanged when it is too small, keep a zer=
o
> handle as a no-op, and document that callers must keep the handle valid
> while copying it. Warn and return 0 if a caller passes a NULL buffer, zer=
o
> capacity or a buffer that is too small for a valid handle.
>
> Unpoison the copied entries before returning them because
> lib/stackdepot.c is not instrumented by KMSAN. Add built-in KUnit tests f=
or
> exact and oversized destinations and zero handles.
> Later patches add tests for stack depot internals.
>
> Signed-off-by: Caleb Kan <ckan@cloudflare.com>
> [mfleming: reworded for compressed frames, WARN on undersized buffers]
> Signed-off-by: Matt Fleming <mfleming@cloudflare.com>

Reviewed-by: Alexander Potapenko <glider@google.com>

But Sashiko is right, the tests are worth skipping when stack_depot_disable=
=3Don

