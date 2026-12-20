Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A6E82606A325
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 16:06:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=UKnDxYAx
Received: by kanga.kvack.org (Postfix)
	id D35636B00EF; Sun, 20 Dec 2026 11:06:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CE6196B05B0; Sun, 20 Dec 2026 11:06:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BD4C26B05B1; Sun, 20 Dec 2026 11:06:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 91E066B00EF
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 11:06:19 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 022731C479C
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 16:06:18 +0000 (UTC)
X-FDA: 85564838478.29.55F6A85
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	by imf27.hostedemail.com (Postfix) with ESMTP id 048BA40003
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 16:06:16 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=UKnDxYAx;
	spf=pass (imf27.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.51 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797782777;
	b=HJNZ7dRZTgGKPif2rTXeTNQAarkwLaj7BtAtm/PwaDpwDDsN1l6lMeFZnnxYwBbcTb6iWV
	ZdIbAlnKMJiwzHs/XwlAYe5q0GSGPQEnqT1oSHzft2xFEusMZA2y+GUzQyGYy5robrnM9g
	IwT4qeEzj2tOFrNwsfp017Bbw7U1M/k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797782777;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PYjZMC/foKP+FBeM34ABs9aonOhtqNcc5LR3zr0/sVg=;
	b=5Ly6ZxRXpl/ml5oAluxQ0uqLTROE9wNI6BV25bNTAwWjr8qgN4q+SPrxHK5QJV6sz7j7D8
	J7203efc/7JKKC0vWRjJRNJWikSOEmGmYmnXWLmYB72a3WgQ1ZAAsqdjjFvAUB93Mr57aY
	SZvCuqu5VKy/AYC7Yd/7E0pcz/t9P0Q=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=UKnDxYAx;
	spf=pass (imf27.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.51 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so26880025e9.0
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 08:06:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797782775; x=1798387575; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=PYjZMC/foKP+FBeM34ABs9aonOhtqNcc5LR3zr0/sVg=;
        b=UKnDxYAxqD6e73B62YVsT1WtT2ZmlJvbJlAMKMZg7NKjJQhefV+7JEHQrY+sq5BswX
         UjnzPpAXnv4W41BIJHKKYsFJCA5/eRffRlFLALINEDlubGH99mE+4CJox/rCvEtxLac3
         zJQ91011Be/usfA+iFRQrQmgrXIza//8GcoKw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782775; x=1798387575;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PYjZMC/foKP+FBeM34ABs9aonOhtqNcc5LR3zr0/sVg=;
        b=CKyIWc7JoJZ2B6sd67AtPtqe5YgxtgtHxdY2buvtL8QTQ3LTK7RhjUdxruie0ZYtRT
         AJJKwJ1xGZvb4AZDND68QHhqvVelCDZaoTVFf9x94AnBhX84XzP38mGujHqpTUObXuJa
         APyr++6eGsK/+Yu3DBjggA7ezhhn1+teOAbghrzm7VRxV2j8YvT/COPEz9H4L+xrkRLp
         ze7mhu+TlpDkj5dV0ilXwRt2IfviTp6SCp2Y82PUwSnhbG8k1AAfNppuKEnSJXiI3u1q
         Fg+heAe/1Z3lcDn5jzPIpEGo4knLgL+yYBlkQI2vLRJe53wBHPQU0rkzy1wdNWE7iVK3
         yNrQ==
X-Forwarded-Encrypted: i=1; AL+hErFz3N2Jv2Emb6Cj7K8pBoSbAvCIa1i6tDFk2vh/eq04lCKTblW/bkV3q5eAGnbKx4QJq6Ke7Gk2cQ==@kvack.org
X-Gm-Message-State: AB4q+uFX+2G/Mmmgtcs/OeVz/VnWx3nfWplWiz1ffEOn/VHtAb1jAsW4
	qinmUoVHzHurEpF4CoL0cPleZ1OjRFhZz6Jrmabt7+e4o7GQuYU83hMC3IV2oz4susI=
X-Gm-Gg: AZFdTZdx2gru4oQzMQOudruPmG/odtWBq14xKSnMmgzbAK5dw3gzP3W8w9+DgA5FBUV
	IPug9NWjv/lbwVze/MN5275p89IUhSwNUJevJDFbYgoHWo8Mp7sfBhWVbFFffriRXIFB/RsoLWs
	Q7G8fWG0/puQPffmAUw0fqHH71AzCaR4ms9+9YRseOCPThW/JE1DuJL1+YLSOABY4qgV4ZgKBUH
	2zN/rzKZhfpiD+KZXuFv+ITLularrdeNZd+kilRUPg+DJDCq8TZezgfBi9vW9Xc1LMyurs9rZdU
	d+gb9hkosL6Bp4Pt9gxQqkI/y0QNe9rZJIO4a/9hNUV83k1Y49rk0HHkizmT+Ct82Z2PWA7sUZx
	0yviGVnz9kI4/wrTo6OvQFNTBWJAf/VmTzv7vnAh7F9f9WWRmiV0t2Efdp20sNeTHqNxMmbA9ii
	o+Cw/ThhXP47qMPdhUxI84o4VTUuKVCeYkbz7pih4pCjDQjRRmIcWNfE+3i6hMfKWPMiTZc8CRY
	jPR2qFF2+jUJABgNQ9NkxUghaocllGP+uSijpzUtxztt6U+8JI822gQX7qXk7AyU2SgH1o1+jeV
	MyxsdZsX0IwJZ4SsuVb7fEYsx+SmLJmVxwy4wE74thrF7up1crTmQBzJaUZPS4CaZiMtG6DoN/4
	G0bCAu06ZRMNTGDjPiGekrLHIenGqcFX6qg2udP1O0snBd7SUV/ErGBRdAjsgErmmHTHbp+y4ky
	keKaC1PxLFm1iXD/IrsC6aFq+C6mcfNgvsew5SFFYRUrXXszyWNLtmejSSgfyhUyCHqjtb0phG/
	vPtZtHzv/66BSNYNHmhdqxOo+9l92g3+/lxzTyH5WzDN30ptAMdcS3CDZyVBd2HpA==
X-Received: by 2002:a05:600c:4e91:b0:4bd:bf11:c3cf with SMTP id 5b1f17b1804b1-4bdbf11cab5mr28171825e9.16.1797782774562;
        Sun, 20 Dec 2026 08:06:14 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056841sm117593885e9.13.2026.12.20.08.06.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:06:13 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:10 -0800
From: Chris Down <chris@chrisdown.name>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>, Jeff Xu <jeffxu@google.com>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Andrey Vagin <avagin@gmail.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
	linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, x86@kernel.org,
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com,
	sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 0/4] mseal sysmap: Choose system mapping sealing at
 boot
Message-ID: <ayf88sLKTwsm7NuD@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <axrTVeU4vOf4hM33@gremlin>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axrTVeU4vOf4hM33@gremlin>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 048BA40003
X-Rspam-User:
X-Stat-Signature: xx6ziegmq7oo7w67yxd3q39wjg1jpq1t
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797782776-656342
X-HE-Meta: U2FsdGVkX189sFdfFpneK7MpfwXVvMR5OtPVxtcyy8GLPdeCC3ZkrsGoAAmOl/pwpIJ7+wXvxWFg3gSsU3YAXESr0tA8M+rQ+r/Fy721VFeM4gl+Pv85/+P50lpwuCAzSSS90b0xfkzUYkw/hmliSip5UiI4JjNysSUgHkJNIJ8NnvlrMtK4jLFGC/uG2u7Jj2YV76FoPqkoZbCvPF1O1LAHmXuH7OMQ2l8jteoVaSDYP2vr9Y//ufUiRgYt9pgXd//IrA67/wHkzFOKTSS5ggSjvrvvzD6mgFb4YfdA266B15skafrp7VU/NwlYSCPPKTF2nbDh+CxRbqvqUdLQD7TuQJDqwkFoWAP1yA0xJBYJbIz1lwNNWjQrCWgEDAsO18I47LkPsZjaTqjbX8RP6NoEE/Df4e+QbRqiWvTTtAV0EvhEuNWyplGS8cj/lSzX/EyLqJMBHZeUgwVkJXENbbfbq2O3bmWEZYlSXlDqrDSa8X/N0tawjERCA2Qvg/agktbmT6t1KgUzeAsgm77FqCbvtzFRiOBH0Pd7FofMTa9a8yQAPMjgR9daqdGsPuEH1ytnQ1NybTczE8768QsGCWFJZQLCTpMOtSzZSgrKchR8+0bQupDl1WI7ORgSGMoI5HOw8w17qgIMTe02fc+gPJqWHLy6GhKHTOxzsdo0MlT5/5G0Uu/+rXrxx8JKz0nNiAjwjn+1TqvmdNjcgRO1hLRMCCae6CWwC2NeL9fAo61mnhS4AgMbTkJTxql7XUSCF417xxU7o1CyPK4zhuKx2bFteZS2PCq2gpW2ACJ2CYj8PqdNUG+no9cp6zj/Jr0m9yrZEYkb/RSmNUwGJo9IrlQ3bsxv3ArvgjfefNTM74zDO3TRMpq8Of1M0j2yo0LOOf+GfDJZjP1m+v8ObDzEyZSBzV1IF67keatF6igKBh30Cxf91+5WR7DZbi1xo2dIJA+PQwDeuTahlPD/wkj
 Z+ZdQ/Wx
 dNsQJT0us8zfjYoQS4xAmtWkgiQncXP6DFrd317bH3/mq/7Ov85pxtYpjCALlKt1KLs3rUnuS1wHXI1r0nYsBxkUDh1sGbD4xbg00To+jPFJs1yPXx8fUYuc5S7m3iAxddRssGvM3R5r2K7OKvqk81PhnPqCC4i7t1YdugXAIdvxVIoOddOFUNZgewBiht619580fo280zv6AhoPn3NGOwrH3lMUeNSsfEfJeHk6N+SEkhAVW3RlhC01iQ+hAMWDf4iUFe7Vfk/hy3I4czCALFjlJZdiSW0HVPuHRyT3NTt71r5j0+Vy21t7X2QUTuE6Hq+7NqxE2b/9KwKG6GuwrwNPB9cBcZxfRyIu3yKp2PykRDRYsifLffyIbzu2dY1o8Z2cAoTEsKaWs40ENdnuHbt5ZwJX58Q74/theVgPEs5+a7Gef7kPmxXzk/rKD9fP4J1rXWBSgEch4DgqRgvRjJmji/idvTBXrc9oasO8dmUtqqEiYn+M47nOGLFuTBytD1S2RR1k72Uxe438RZT3AHndIQJAcrDG4SQbWlp1IJo87v8rq9eQcb26mH7pzn8TLYXkbQkTQ5xUymc8Toch1vWWSgK8PuyciGkZoO6etYjWJTg9GgnGc70YuyTYDE/cAmrp2mr0figeOspx+HDKj3VwmodzWGJjTaXjl
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Lorenzo,

Thanks for the review!

Lorenzo Stoakes (ARM) writes:
>Andrew? :) I don't see anything on-list about this, so presumably an off-list
>request.

Yes, that one was off-list, sorry for the confusion.

>Can we not just have that change be part of this series?

Sure, I'll put the move back in for v5.

Thanks!

Chris

