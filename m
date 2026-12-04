Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3C17A606A330
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 21:18:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x+62EgoH
Received: by kanga.kvack.org (Postfix)
	id 447916B00EF; Fri,  4 Dec 2026 16:18:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 41F656B05B1; Fri,  4 Dec 2026 16:18:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 30E096B05B2; Fri,  4 Dec 2026 16:18:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0D7C56B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 16:18:07 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 8AB231405B7
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 21:18:06 +0000 (UTC)
X-FDA: 85507563372.05.2DA003A
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	by imf12.hostedemail.com (Postfix) with ESMTP id 8CED94000B
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 21:18:04 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=x+62EgoH;
	spf=pass (imf12.hostedemail.com: domain of andrii.nakryiko@gmail.com designates 209.85.128.42 as permitted sender) smtp.mailfrom=andrii.nakryiko@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796419084;
	b=2iCnYLXj0q+coXtfxQIBDpK/pD79OMyJNA023QW6A/YJviO75bSgoY+Y+1jW2gXtYtHT37
	O4cpvf9lHkO0yqjvbHpfy7vM9n/Cv/kN8P/FgIDo3hduTr8PmOhJ1noO0aod7ixWSPjhga
	9k56E4fQtbLQicnWX6sg4juXxE6ImbU=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796419084;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vLZQnPbBgvQ/suvdcFdBsSeBDTe++CEBkYD/9d1HfNA=;
	b=bsxZbDT5z6WKd010BRgLjNoI5OOAst1R67eXXrFodfus0LQ/xKAzYl3Wei3PuxqrUYyf4/
	50Ba+MVCCm7cLDeJSXdtl9Q+IMeG6puJM6MXwsrU6RfsZ/OzXpk54ts1FoMbxpPCRUL/9L
	8OJfW5vC9OATfitwplSYLegUJy9O0UA=
ARC-Authentication-Results: i=2;
	imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=x+62EgoH;
	spf=pass (imf12.hostedemail.com: domain of andrii.nakryiko@gmail.com designates 209.85.128.42 as permitted sender) smtp.mailfrom=andrii.nakryiko@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso13114845e9.1
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 13:18:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796419083; cv=none;
        d=google.com; s=arc-20260327;
        b=jLyQ5o99sWy96YTDp0NjUaVBKYGWCyKrtCGTjEnKePBjiymuyvclnjD2zwlf+n7yMx
         tu35CONmCiltDKn3LWqQx7lXQL4Iu2zWpIJyU046QHxi/AUnYKfrbRULxEdXPrNhzKdP
         z3/lMxjH7508t4WZJgrBgCFZ6LPPL0FMnH9NzFZBnVGa+8ceeIOwoJZv+93LhpXqF3hd
         D5By9KEk96F3ovxaEJoSD0bxUmzw98jtZLzd7ao7ol+vLJNYUBk3wwGG9t0ie22hgjwE
         3ywbtbD4bqA2gWmpTyq73qljiSKcIR7o8rr0icAjZGRstjnxarwzSgQSkR/SOxO5UoFh
         C3KA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vLZQnPbBgvQ/suvdcFdBsSeBDTe++CEBkYD/9d1HfNA=;
        fh=qmas0npUy/JWe6OpzgXOFPRp4iTHjbD7+yCOxWTEg8M=;
        b=XJ9OqdhO6tRWbx1ZyxtuyaMK/cSQK0C8cKZjheN32AoTRnhNZ26ojUsr4J0uid2Uhc
         P9UGYD5ejojhmIH2xGa0atNFp1/qxpWzLrE9w53h40z+ivfgU2WhtLRK5ZsQuHWuHV7K
         7MuTXHqZ+eYg7Mj9eI5D2m1Ng4cv3APDNHqV4ZwL+IDora1+n6yGvalclZflbQ2ClkMp
         W09IekevJEQoaCne1si8AkyvW3+XSKhhTmW4PtUU/ufsKP6gfMzpguy0asA/flvY/+ze
         O+xC/fuXxUT7BqPA1g2x81Ahwr/Gt1Iv+DaADVedZuvdGgFtkkG9Nd6HDcVDcwkLt6Td
         ytUw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796419083; x=1797023883; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vLZQnPbBgvQ/suvdcFdBsSeBDTe++CEBkYD/9d1HfNA=;
        b=x+62EgoH0heJPljcduSNQ1rfoOhiIlbx5C8aGHFcJ+eeQdGB38kIgnOi16KI5YeXaA
         X6KKbWwBRz+0t5TdlEGeCFY9sTHGFnu4oNDjSn5HoFjqGP/DpQrCs19ZzSZ4QfjdogDW
         QTQVXDeM2v5S6uTh/wcTtvzKA7ThFtzabS6BcAXtC0fbSsb0Pn+kZr1U0BzTf0MXB9f8
         UTW2qS+rlf/uf3uBh5n9ZVYTg7tfpsIO9uIm7JAgap/Wk8Cl6cthwdgIblb6U1ZYi6lq
         XsggQUzVUKbUmLWkQ07xIOHVzfTVTcx6dVblHwIHtRMgFbdcPN3d6rPBNX5GU2sxXPcb
         craA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796419083; x=1797023883;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vLZQnPbBgvQ/suvdcFdBsSeBDTe++CEBkYD/9d1HfNA=;
        b=bgOTtSIBeaOfXlfTmFr52/BxOCwn9lKC4Luzq6NTcSoJAJGDYm2nmjI2YOAWMvX9gb
         xxlOIE0qJ/HH1U/WDVHyZfJzL9Kamb33MCnnsXd7l1wdaClMhj5Aa+sVFPQ1V/kdupal
         cw1MJ3czF0ch+VlPOUuQ6EeBEz1fCLJWwbXndtd9gVYRlFtD1432XgNpFd7R1NpMYd+9
         MlRYskaPdyTvAKHBrbiJ+0EGEe6DEfB6Vc9L7jaE4NS7PlYbWrCKsduEtFLoBVFTtjJJ
         yL+jInf8t4n9iFUxom12sJpL4VFFfRBkVe+ozLZovhZlQfx4JRB+GzeGLAtVNKoSR7DI
         e3Rw==
X-Forwarded-Encrypted: i=1; AL+hErEi8n6EYVvBgaS92sahF38ve8aMPHif0TCluqusnqQ7zBKXYaYPUhvCdd4PdTo8vz2x9WSeVBETEw==@kvack.org
X-Gm-Message-State: APuU4Z/YMxLd4b8p3zhtrbj5xaaT5lijLmrZCOkgr7+V+ZKL6YBHwRMA
	F3wjXhG2A2ZPWWTotuuMNB4TvnjCJ+GpE0BLtw5gtaHuCZ2nFUMCvuEIArtYtZFon5mpbPwXylf
	ny0gbZnXZp4HJJExHPdBGOxaBprTAAkw=
X-Gm-Gg: AZFdTZfn09j9+mvvm8bV1CWwwnE4x+RFq4VlKxb2FwDw687i2kHC5ybz4vc+4mFftrO
	oViM/JxqjQtVj3uqGF2Vkg7a+HZC8+5bcbi2cJ916ygVNCYfEXdY9e2pltCdE+Bkh4pqiBV62XB
	HeR80TiLGKWX1R+zgblWr82X/2Zv21VQf4967bHjGzLIdd81yCGRXCl8gh+i9wPG0AOOIbsY/kk
	myE7MVPN63AqBxX/NmyeebRj/LIV/1pXgwbtsehjvzhWBuG6+14xIHZTnr+l+dWXW6uaM145F6w
	kPK+l/O/sRnH4e0wUjLfc4wMV1SZBzW0YeU1Iybt7dthiB/R/rU1RCYonhSF0xhuPVKgc3Jr0wJ
	Er+JjPYWjPGsAMuSfHsWDE/yBXehs1REF0DBFT9vhLnmXsFuyiLJgfSHQXq1iSMv0EVD3Z7QYjT
	4M5tvYD8VwD2LRAUOqYWP4ajDSCTgPAH311g==
X-Received: by 2002:a05:600c:4714:b0:4a3:59c9:a756 with SMTP id
 5b1f17b1804b1-4bbeb850fa7mr63649945e9.6.1796419082793; Fri, 04 Dec 2026
 13:18:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203-cow_pfnmap_pgoff-v2-0-2e06735c100d@kernel.org>
 <20261203-cow_pfnmap_pgoff-v2-1-2e06735c100d@kernel.org> <axF0VqUwSjUTIZWY@redhat.com>
In-Reply-To: <axF0VqUwSjUTIZWY@redhat.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Fri, 4 Dec 2026 14:17:51 -0700
X-Gm-Features: Aa3M54rfpDkN5MguQo_Jn-79sdCW5JjxaNu2id8WU7YZc3IHQaPUyay8GSci_sc
Message-ID: <CAEf4BzaV--9sZ5S8PsV21xX4SPf=CBktr7yimY1b4CD3LcGhWQ@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] uprobes: skip mappings not managed by core mm
To: Oleg Nesterov <oleg@redhat.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Andrii Nakryiko <andrii@kernel.org>, Nicolas Pitre <nico@fluxnic.net>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Jan Kara <jack@suse.cz>, Stephen Smalley <stephen.smalley.work@gmail.com>, 
	Paul Moore <paul@paul-moore.com>, Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-mm@kvack.org, selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 8CED94000B
X-Rspam-User:
X-Stat-Signature: 4zortz4zemp9914tapmr9hsux7afcd9y
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796419084-936276
X-HE-Meta: U2FsdGVkX1/GeKYPfvUxDG868YtMVgvWVke6HUkVdEpkcjxZagAKqr7RTL/dxBKf5VNeqQmkNlq6W/w7fbHtb0DUVPXbxqeic91rJhsVS+lI86KFEj9n8A6kqIVHMesP5nt9ROp5A4kYEjZa1w3a6QUojMTApudAqM2FK4zfD2/vB+WvvvUAAtReQijpY6JZr6ZZtRULLFiZnramSJRFCLbqsyxbdZK+6dPHEhF/4OTCDBtUnGz7BBVGkfRdseYADSNd2YGowpHRBNjTp1fRuJ3ho3sGJrQTQK1cw+GgmCsiszGnUFpmOHbsg6WjJYWdUJ9EkPEU7FfAWZ62f9W7z9ZSXjcr/hR04tvWZv7PA4DfFP6wGbau/8B6+V6UxnHa5ipVgM6l3WtRou3FBfTCpn71g0eQXwZl+2h5pyWFFEeEUYDcXEfNWFRvLcV/UxM45JoN8ahZCNLO+QVKgPRXxN898piyUmQJetB2j0CHdbTjrgtzL71NsjCvTA8xPLiSKbVMrMIhYJl8xTN5w0t0+vN2ur8ilIpeohrclrGq1TKotVhzOhJZjOp196CxxZWeGXGFcf40m0r4duy7IQodXDXt0UGsaINpWP0Kg0JrE+x6VsmlNoNPyFxIlVWIIW0TBrax5i+Tp0o4puhqRIEg6XaPviaOf+EZBFOU2L2bj3qoqj4zf5jCV7CgFZOkwR9+3NzQVkpG4GPZupSTtV7B9zNEoZuSuaaxiaBxghR5lwqNW81E7mF/vEz1/w7/sLHi9/wAec8FL0+hDFLUrurleW/1AD1OPuzAwYPplcvuDS5wEQBKsUDg/c2FAksyxbFbISakSOz/gLrpGSWtGmLPKbUGGUf8Ow2ydpT3qczx3CITgkPUVMdld3o+9gA8cvqoRKjLhtQw8RtZl+umPFbjWmmg1fph5aoB0qvDNB0CRl8GB1z5OBZol1XCdyFE+422rIbYFsc4Am9VLVyqVF3
 p9ma4jBH
 bi3Fm+Kv+hzFyTUFsLxyHKuf89EpLPAqlnDHNHeHQaIVlcElj5iK393HyeTH6Ut5FLs8NTC2Md8x0owKa4/ae2T4k8FcvPbnz0DfojDshVFTheym/Nmzm1OQCQovCepOdFoWekZZlrE5/MA8uXPi+ukDgQ/gHXY+CEnTn/77zGbEoTSQkgyg3cSkFYfixRv5Pk1IwjBcePvjrG5yQKVypz9XaK+faS1CE+6/5VzdE4W2n0dVyU6EkBHHhIWwcwvmWImn7zTko6c8GMDDBMgYznyJKqZB4gFuGdIQ/v72mHsRSwYuXIfrjc5no0b42NGpw6YuMSnO2KNJPYPujvIw3ACV/PogojsL5KrohyxW2Oqx8Dy5A7i9utZT6wbaoeh4dbDLOh3QKjcvwmx48xQxT1OxmMEuYFYBd7dC9fwkO7codPKtOEMtC5l5qWLqz7dNgfKOcauvr6pLDDbszTmWJ+BUSfkj4CxSn4C9nPT8rGrIfvAeYeADKn8QGZenf9DVgVFgs/z9qyMEDSMpFU5o4I9PxaU+SPyw6Wx1vc06pAtY6tBRTJ70K/iW4baoUb/Ys5jQ9l79IsEsMhpk/8PbIO4RAMiNrRWNjcUIjLv+hw21nVx1F5wfOtL6XF7qvpN01oGlroESyUmahHejtokhG5Ap1Jwl06yt6ABGk45SEBUgPJFYnjja1wsdc9gQ5y0nMG42pP+KcyyKBU4byetjnBOOQzqaWi4lMs/wYE0AHojNzx6WufgbmAUHyWw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 5:53=E2=80=AFAM Oleg Nesterov <oleg@redhat.com> wrot=
e:
>
> On 12/03, David Hildenbrand (Arm) wrote:
> >
> > Further, since commit 83e3dc9a5d4d ("uprobes: simplify
> > find_active_uprobe_rcu() VMA checks"), the uprobe lookups no longer che=
ck
> > the VMA flags, assuming that a trap instruction in a VMA implies that w=
e
> > installed a breakpoint there. But we never install breakpoints into
> > some VMAs, such as MAP_SHARED mappings. If the file itself contains a
> > trap instruction at the offset of a uprobe, executing it in such a VMA
> > will find the uprobe, and instead of delivering SIGTRAP, > we let the t=
ask
> > loop on that trap instruction forever.
>
> OK, I guess this can really happen if prepare_uprobe() wasn't called...
>
> LGTM,
>
> Acked-by: Oleg Nesterov <oleg@redhat.com>
>

LGTM as well

Acked-by: Andrii Nakryiko <andrii@kernel.org>

