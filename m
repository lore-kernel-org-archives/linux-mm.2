Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 095D1606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 14:31:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mHwmCeW+
Received: by kanga.kvack.org (Postfix)
	id DB9016B05B1; Tue, 15 Dec 2026 09:31:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D90626B05B2; Tue, 15 Dec 2026 09:31:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C7EFC6B05BC; Tue, 15 Dec 2026 09:31:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A0F9C6B05B1
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 09:31:57 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 4658440701
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:31:57 +0000 (UTC)
X-FDA: 85546456674.11.D53AF1D
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	by imf18.hostedemail.com (Postfix) with ESMTP id 3180D1C0012
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:31:55 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=mHwmCeW+;
	spf=pass (imf18.hostedemail.com: domain of glider@google.com designates 74.125.82.54 as permitted sender) smtp.mailfrom=glider@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797345115;
	b=McrIzJuPi5yIV7V/XOcj16UHRQdRVKd6fioj7ARhNh6/GWcaYRnErZGUi+wHdzsN9e+hF/
	wystUYMD+jrEN/Jsm+V4TGZn2HPML6raeDC2omVQa2IeMABaJVCf5KfyowlBTGqfDoNaXN
	hAmVBQ4hQ/4aAB+mV4X8G9S5sQggwMI=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797345115;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=F32ykBLQjxYmTmJHjzEqGO0jXFCHoEpn6zJd52efFtA=;
	b=xETRDRCTRW7fy3PI7T+nLCjT4EXlZTM8FTAXjCJLjSj1u8P3Rj9hZH/GTu6//BqCydcbv8
	S04urBdEu6RMKjSJm7fkG0wj1tq+u7pJEWa+KmwwrNYzwuPO+Mssr87MmynWmFMtsBMFJf
	bukd4BfjqHg8FSymvipX4Y0w1+6qPRU=
ARC-Authentication-Results: i=2;
	imf18.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=mHwmCeW+;
	spf=pass (imf18.hostedemail.com: domain of glider@google.com designates 74.125.82.54 as permitted sender) smtp.mailfrom=glider@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5ffcf1681so934386c88.1
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 06:31:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797345114; cv=none;
        d=google.com; s=arc-20260327;
        b=MsLHk0NbUnVJ+A0N/h/z+7417i9Wt6OcWBwndtZxjq8PrQF9kaNaNhlookr5JLFtv9
         ymSC2lQgcHaTZNRpSR6DbeEyLVWhgSUpXTmgD0aVKvPCs+FMSR4VjO0rcPfv+3+TBTac
         hJjOlrdUXy6MkpbS+RirKuKx08sPAoWReTPx5uu59MfJGbt5r1rr65y8qna+VimbLhmf
         o0JyGH7/t0QtQcIh15kQr9jVype4C4IBas6fM9yT3CYHJo4P98Ib2ghw0CX7PE4Tp5b3
         Jg2CTYHTxDDP0HO6Wf1SjTaJwSw23gesSqZsHoO7lO0JRdfUcjWL89C+zW9swrxP2rfj
         eHuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=F32ykBLQjxYmTmJHjzEqGO0jXFCHoEpn6zJd52efFtA=;
        fh=l89uaLtEGivUSKl/zEt4dl3Gv/1PSB/stzKBmSh++eQ=;
        b=QMk6tO38IDq7sr3OL9l9sx9XZ9ChGgZsULOeJ76cwjt6bS7KcNflBeI1j95mMNJGJk
         zbXGF8xOyZO81YhCbPQF+HNY7yud48+pK+b6Q7opmYKgtqtaUlAABW6JDKTyzy3M4WxZ
         fo/dYbGfG2zrW7ZsxpEXJUV5qzhUG3RhrZAZBlsilRxShWHYHP62qh3Lwm1BB1L1bpsI
         Hf7TsoUSOcOcS9mFLlkbB+o/+DFZYwMTdj7mkQSU0J/HKVW2MPoZlZ32PkPTalLFCMtc
         gR0JYT6yGGvxK9XkXsIgKQbNLSJr0r6qUQI13tIT9xy3m+84W6infC0XW6e8um2MMkpn
         +fNw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797345114; x=1797949914; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=F32ykBLQjxYmTmJHjzEqGO0jXFCHoEpn6zJd52efFtA=;
        b=mHwmCeW+4d8mTayNlamk7tAxFvaYwJirxvY8LelMu2g/UuFMv90uhgXPyG20qgQhS8
         LYvnWH4PGFh4NLpYjU5uCDKGtq0L4geBi8JhJpnTxknJNSgag2Dbmjnw7vyH3X0YsmEj
         0pfM4gsiqmmfQAZgXZcu3MINawlyOQEa9c8KSmX9idvKXFWJ0z8VtdZNJh1N5zZtR8/i
         Dl8u7MlArZ9JIKzLmAbVLsObT6xOUbP6kFxM1G5XsS49RBkUvTpk3ub3cOQoVSjxTJfE
         9wj65tBDNREjiVZL5bHlJhjEKY88wLyKHOr3AO97Wyv5iWvpb7105Cd1YXFREouvkbqX
         IXGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345114; x=1797949914;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F32ykBLQjxYmTmJHjzEqGO0jXFCHoEpn6zJd52efFtA=;
        b=vKO+F0/8BwftFLbTkhq/yqy4XkZHEVJBhT9yvd33DiUOuGuAf5jvWH08ZGMtD07DpB
         SP7SieGB6bFB3F06HiiD5Qw25PoHvHLXk+/EX79Qd6bFflcsdewu36nQzt/IwUyg3Iiu
         WiN35ea4coX3u2miWMNwEYi77oCEDI6pR2IaEa+EjHWvaiwejxGjwAciZmw6B7sL0G2l
         BITPUKDAY9yaOQt3tF7c1Jvege5BJPWp5G835VA0+o8qiKhJ4Cx0EK3blouWDT1t5Ndu
         Z7qrJbJycsw3I3S5gj9o+stmU+BkAwgjh1VA6MKldprhjaiEH8C8jtzoZNEXPwNWD0+/
         ouAQ==
X-Forwarded-Encrypted: i=1; AL+hErGFHiob0nolZ5Vph8DMkBLrmKcUDIXYaya0z7wHCXbSdtbTrlBH2VBJHZUrsR0jVJsir/5WE3gXyw==@kvack.org
X-Gm-Message-State: AB4q+uG5b/1sycy/Am4dPqpK/F0kiYXZxXQxlNI9JLJR8mnQJ35PojTe
	vz5YOevNKJOOYQIXALz1vDuTIpf2s0W/tTwRiqUBHb0WEKTcRwCPQOWOPQXi1SxcPLUuCk3rKFm
	kx1rVYgR9nYkA3jpXq5gjv6rtvqXMSAFtO8qfCv9C
X-Gm-Gg: AZFdTZcqGDkgCB3Bzk2+a0/V7urmYI7wBd/VY1R3rBPcK4NC0K0s0JH4c1RMZeCKhSV
	aFPDtyCKRV4cAO+TgClEZLBCvjyv57QoO87IJPrS5EIic+OqGEcNqL3AhSlDu/Nr4B3DI6NHPsG
	hIjBhhVxHAZfDtnPwTP3MrR5yCcxD9Ur7JxUIjH7yRJuugKNLWw7oSOx9zgs90r9AUPeA/6LreW
	aEZMdcTZL7R0m3QL8VwZabaxmP5qAHWTyjNiRACXFj9Gi8IIDnIoZR1mIasyuOjO604RmGpVBQe
	7gLgIhVfuEY7+t0blhaGhoSJa2+qnS64k1DKCkTlrDUcVKLKEWmooLjeMkGBFCoBBkaWSW91adO
	6a7apF5lhxGXrQuwRGyBXCFHO5ehMml07W2QmFOaGLC5FEz8lNdDRhUc/iuKPTZUCUM9zXbCYq4
	eTvlhFXRTjwWW9fg==
X-Received: by 2002:a05:7023:c9d7:20b0:1b5:8265:33a7 with SMTP id
 a92af1059eb24-1b783bf4b70mr2128636c88.17.1797345113047; Tue, 15 Dec 2026
 06:31:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207133807.3175503-1-matt@readmodwrite.com> <20261207133807.3175503-2-matt@readmodwrite.com>
In-Reply-To: <20261207133807.3175503-2-matt@readmodwrite.com>
From: Alexander Potapenko <glider@google.com>
Date: Tue, 15 Dec 2026 15:31:15 +0100
X-Gm-Features: Aa3M54oJC3S40WaqJsMUGGnxOORoUSXxZ4k5gSEXpJ5VMgnXnfxE3Qs7wat5z74
Message-ID: <CAG_fn=VT5wko6u=RDK=e8e5DKPXzhEk6ZMcgwriYuVu0DN3hQw@mail.gmail.com>
Subject: Re: [PATCH v5 01/10] drm/locking: Zero the contended lock backtrace buffer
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
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 3180D1C0012
X-Stat-Signature: xnyu59hn8ze67iyon89j95mzkeykuko1
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797345115-194250
X-HE-Meta: U2FsdGVkX1/fqccXFxumQpm5P/Z4enoOM4rXf8lFNctIwr2mtbfbBv5RoRlHnwObaX95noOD4qulsYGDQ8+TxY9zBWIna95u2ZlQ1WAI9DEfde9NxtwMtch7HhLAhUtMF/zt5wZlhJiQTA2qKufMW+VWf1PCiO7s0ZypayV9m1X/++REnOuK4IdlF4tkmfkkmC9/zXq+tQE24o+xr/SIxwrFmrknskGYXsGuXTpDhweW9oNzeLq8M4k5zuhH7Pvui/NfdybUwnN1tVkSZ7J78oUKpeH5Md2gFGkHX5cEXDNIFcSV1NyhWimsNcb+GcZoitB3LWxS9v9JonVFwFxILFP8dDBKRMlkrDiQbvtqOLD4ahmMFC3sUWlLvBxY6J8ica5ZzDGb4ShrSttrDCrQHYQ7b8r4/EB98mBJ0rgHdFC5wdmwXcqPwiAn/FnDHppHqvTnCML4sVuOnJyf48n+A+Re8P0s9ELUMRcZ4oiPp/Nw0Kep4unQOg40AaXjBLWtbbT8jV754ZujQyMUfxhWWEbeEozyXaC2GpBop7rEi1PJBEmkImvJINzqFVgJ46+Xr/IkXygRXJhCeHScBvMuWApbTSf8SH1AITHQc42QMYLJ+/hPpwm+w5s2bObJIE8jAC3Q+QTVQ4Fce5dmGIbKdDXOI3A67ZgpHCoFTmpfIG9HpxfJJEWcLExYi3mYVHXjzrRccyEtGIRWEIuaHuVhDNAGueKXktwbFlIkJ55YyQd5gbWPC+jzIOYY2jF6rfCyyxDiJhtSntkXb9XCHjvh+UxgLdJZvcF9CA90hw9e0I/WPgsnusAi7XSLFaXCF4TjG/p6uQ4LO+SqDdIfK26SFvtaL4bdGw12xAcixnabI7nC2ocJ+bzeRr3YxGASQiKk2H6XI93+pWp8ADygOiA0i/pD+WzN0UElrNFJ2VY2AEZakEtrHPsLSVjjKvyureZ+JvDKh57J5oz1VMWX1Bo
 lVsCMyAx
 cHuR/zRci6fgQPu8j4D4VWwgE+YuqQwy/y5ia7dEncvY24WSvwYHYCA1erDAOi3sMjqMSLYa9D6vBI5fTToQQ6K0o3avsH5FOFmZuhOwra5C/lR3jcN8/FbByAjapFrd+2bLJa4voU8OcuW/BBIG5QBwXTWo0Zfrrt0AXdRrBnBBhCOTOmrrq1HtOZ6uJntJKSDgIuaJ8BB0GrJcsSTAIWlvqkle9O7Q2a2ZiZ20a+8C5V2TfRNVM/w9KNtOUgIq8PaMaLQyTbd23gAgBz94VI1nIU1G9ACWQRxkK0YJkFaSpF7TMfnjcUvL+cPbEIHIv79UxzqHcCG/x/UhCImsrjx+pTyb5wyfxZpEJJTZF9rhd/vWIW5wU8Ql1AXfdcK0Wrf/+MruOQ0dskkHcDWVPT+UYOTJ6bjFtFSRNcyR7VjtghUHSqis4Ej2TP7tNjeJOjy1MP2fsNyqd+OWynhhLY9vAxxPG7eHFGXC/KEGlNKGwGd6m3ygQcp/jskcfwD4DKe9IVazwj9RuTkQeFXNxaSRZ7ywpbZAO5ucG1BWPPfYVKNTcdXj3o5E1yi3JNOPDvURZc1ysUM/59krJPSh2IhKwMXFlJ3jlBGmGNvoquuwnv5nLXaUzhIPSeA==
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
> From: Matt Fleming <mfleming@cloudflare.com>
>
> __drm_stack_depot_print() prints its buffer with %s. If the GFP_NOWAIT
> stack depot save failed, the handle is 0, nothing is written to the
> buffer and drm_printf() prints uninitialized memory.
>
> Allocate the buffer with kzalloc() so a missing trace prints as an
> empty string.
>
> Fixes: cd06ab2fd48f ("drm/locking: add backtrace for locking contended lo=
cks without backoff")
> Reported-by: Andrew Morton <akpm@linux-foundation.org>
> Signed-off-by: Matt Fleming <mfleming@cloudflare.com>
Reviewed-by: Alexander Potapenko <glider@google.com>

