Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AEC1B606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 16:27:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Sypk/fGm
Received: by kanga.kvack.org (Postfix)
	id DB13D6B05BA; Thu,  3 Dec 2026 11:27:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D61746B05BB; Thu,  3 Dec 2026 11:27:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C2AB86B05BC; Thu,  3 Dec 2026 11:27:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8EF706B05BA
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:27:50 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 9E5C14075E
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:27:48 +0000 (UTC)
X-FDA: 85503203016.20.755E831
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	by imf29.hostedemail.com (Postfix) with ESMTP id 8D64712000B
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:27:46 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="Sypk/fGm";
	spf=pass (imf29.hostedemail.com: domain of jthoughton@google.com designates 209.85.218.47 as permitted sender) smtp.mailfrom=jthoughton@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796315266;
	b=s0vLgMb+Kr0jld6Cgx8yamDQTOdIYSIAR9UykhZJJi+NfXcd2YLUSuRv+pRkSJzV0+0czN
	xLQpudrLcWAcBM/nL/EwSkqKA366ZnJFqn27AKKBNvBsuo9/lBt9iXyChV7e0ZL6hDYwf9
	7/ztGect5rmE7lTeOe1/iMRXXPiGilY=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796315266;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nyDpMW08dY8QgMmQ0R3quDb0MxYYIWaf4yGACtEC4C8=;
	b=JtaORtGdyvSmdVirIB910Gtw3H/ZHJiD+qdJIVzM5X2VQnv2olJIyCV8dqhgjVNeWndc2O
	u8d8d7+11Nl+Gx4tvcxufMZQ8Cr0FiRef3mE/xX+vqfShURO4U73zzteLnYNx641PAcBR1
	HELY9rKxYVUzPHaceDmT9BnXmsXHlRE=
ARC-Authentication-Results: i=2;
	imf29.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="Sypk/fGm";
	spf=pass (imf29.hostedemail.com: domain of jthoughton@google.com designates 209.85.218.47 as permitted sender) smtp.mailfrom=jthoughton@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c525857cddcso5135466b.3
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 08:27:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796315265; cv=none;
        d=google.com; s=arc-20260327;
        b=XlwHEz65KRyiLtyq++OB5YGx3enkPiy21I28dcbXTDRoDBSOXnjCLfAbxVIrN6oVtn
         mDI98YUJefNGvbO99oBRXszGmYtNPaB35C9YfM9dpc9PUI4uFG2GYApMxk+VGC1VKzXx
         AdQc3chXRn4fAtvKyfUPePwzvUBOgglMVRdhqwUrjqWSdH1HfmX/mnnJVxCePJyZhOMS
         EbsnCNjL2TmF387GfLWjKF3b1oaLg3AsUYPx7ATT3Ywy972fbvE1pwkCW32hhsefW4iu
         cfFIZnhL5my7q5hqprT6Z83hvmVMDSrS93Rc/kZTP4ZsL+gflZrASgwKUPS4Afi7BLy0
         Ge1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nyDpMW08dY8QgMmQ0R3quDb0MxYYIWaf4yGACtEC4C8=;
        fh=vV+amMXNwgb5l/vx3Xg25/T5rGwk2horE2X83Nlt9n8=;
        b=In7iwGPpCkD5DDTYKHqgsdbXAx94ByKi3P65mu3iaokru0QiSzFntsFNY3t8PDogEj
         cczPdPGp1l/dMJBL5OiifOhxHQI/Km2jdpnbHrt6GHgq8vMJhkuNdL8iJoHrBTSex1Xo
         /Fc9crXX/ibkZcqA0gK5LHClwEvOwxRfD61w1LhqOOKioaJYGRzNeXZTmdxj8oCJm0jg
         pBCPqHHyODhD/1V2dY7yuQqYZB4tfqdfYXImI5KCn46Xl/EYocWTttWreb7FoTChTQci
         jv1rK5WcBJaxg+tDQQeGzxO9ubnbQk9fVDZSTXeYh2UrnWvL77pm1fk3gsFS6yoLiAnU
         TUiw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796315265; x=1796920065; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nyDpMW08dY8QgMmQ0R3quDb0MxYYIWaf4yGACtEC4C8=;
        b=Sypk/fGmavIZ8uB+5RS4Pxa06p3w1ZQecbRGjWzcMEgDLUbIVeQ950eGboeztCm+55
         5C+U7DzzaY1MDkfxWvY1jXPrPgP32DTnMquu6hCN+EU3FbNALR2iERJKr9SHTeFT2mUz
         Bta1LC6h2koe8F2pii0GmxDAKNkmQ9scZ+c5EH73WfJgQGauRDy3U/qJVC3vihQpsT7C
         AM/ns8JIKj4itFVWJLDYqATfg9vqynhmjzxsnig2xh4naH8dcYWGL8NgzFjLOQvEHIoT
         zvjOUP7ugEecYDF8szmaT0ogfZckGfIFQnncxQZ4CzUWw2/uiNIjjEg1BT9aK/FA/+tO
         cq4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315265; x=1796920065;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nyDpMW08dY8QgMmQ0R3quDb0MxYYIWaf4yGACtEC4C8=;
        b=Yon27dISNDt2Y02Yxl+OrfeY5PE8Z2dF5Ou9do3DT34c4j9EMgi3SE2wVya7aEThE4
         gOWtk8NVacIvqsUOx4yz1wIE8D/8VhfD/xir8Nmhl/kCE3aJt2pNopn2/3qOrltAdRdP
         FxGsHKXmFx2rfR9vDQ0jNf0FVElqiD9RG3YzKDfTyIkiHZgnVheIUWq5vNBrjjLraN+a
         YilfhmKCn+kiMgW5I/7sr4I1SHSqGmXXe7StLnSrEYzwggbNHQ+uwxSjC5pWnuY3mdxK
         TNIWX5ZwEj5xOyK3SYDiTv5xm4IN6wZ6dmAuJdfPV0CamWSD7YgSWdbs71gdRJY1+eM7
         04aw==
X-Forwarded-Encrypted: i=1; AL+hErGFxbgwrDoNEp6pPXmWAuVDj1e1kjmtKVpTrWvQjLcIJbJ0VuOtbvNtpni6nlRg4WPQ8sIlfr2m1A==@kvack.org
X-Gm-Message-State: APuU4Z8RJmhh9xee8IDUSf/bSy9PJ9aDmfKAIWNEcN+BW0BJ5NaahYM0
	dYURc7sjCznwwcqpSTm8Azv5Zbt5CY4ghou6Wobj8RHV/PpKSJUd80Q/KQRy1r1k/l3srnShI76
	XOKvFdzHGXc7itYyV0N7QSNddOz2N+e6Cn8AQkd/3
X-Gm-Gg: AZFdTZce0LUZp89/XCTW/T4erIAaQfaxiQbuUyWX8GLkKV1B3QwPxFxNor/0VwmBckC
	9BKT4n8Cf+nx/ek5xO7/vHTL/0wWpE4rQXVSQIpGO86Jgq74Ezzw6vljHJQJiJ0dZU7s6WVOf2m
	SF2zLnoJ7n8gRfqOKJ8qn6iivatbiIUB1oiFV2bEWyU9+boTpA7KtaCov/h5L8/j0avzgipWRUa
	PmCd2yYbrFvJ5AYLuu6P+/mOd1lR1IAm4/RtUdnscmBjyl+pypgJs6hynGauOnHBMfuvUf59WIN
	xW1dnCayMQeWDQoEVuNimAzciElFxH3lQ0nREbdTh3t4EYWz/C9iYW/OzQA2gcbs2Fb3qF2S1qK
	PnfZDM3chf9sQHRRJx8IgKMi1XJ/sLyIGcJzqQwLLDpMWkXH9jV9sZGoF1ePQhLGmvXoGdCYkPL
	Mxl1iKetmKnxslznoME+lMdVE3mzS6ub4VVnwwJFLP6BsRkmQVv2UddqH8tQss2CqfqzqlXk7lG
	eUOpLHFefE=
X-Received: by 2002:a17:907:1c9c:b0:c49:df95:fd0 with SMTP id
 a640c23a62f3a-c519ac70721mr2620749566b.48.1796315264219; Thu, 03 Dec 2026
 08:27:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-11-jthoughton@google.com> <sashiko-outbox-244732@kernel.org>
In-Reply-To: <sashiko-outbox-244732@kernel.org>
From: James Houghton <jthoughton@google.com>
Date: Thu, 3 Dec 2026 11:27:07 -0500
X-Gm-Features: Aa3M54q5v25iyqE6HGG_Z5FXsu61Sks3hdjSG-mR1ZsGJbbu9E94uOG1_ZtVkVg
Message-ID: <CADrL8HVa6Xiae3+qgJ2qQ-m-JrEwY36RPzqiVMngtSpQjZxsDg@mail.gmail.com>
Subject: Re: [PATCH v2 10/12] uaccess: Refuse and warn in access_ok() when
 current->mm is NULL
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	David Hildenbrand <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	Simon Schuster <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, kvm@vger.kernel.org, dsterba@suse.cz
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: domwpmi9ydpkum6pccuxmt613uzbufym
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 8D64712000B
X-Rspam-User:
X-HE-Tag: 1796315266-206448
X-HE-Meta: U2FsdGVkX18JO4NoY9U6FU/xUJ0H+d2zBpYJ7Mp8/LVJP9O333z1h4QVrurPCrddZtqXos75GkWyacOfOHEqG8nYGSc5WQXCqU4EMXIzWk1YUwUdpLj9Di26v5oNcyJmm/PoQ4MRXYfGZicPgdkXZUDADOnPVYPzp8tR5/5xtwGOT61lEcgHc9vHJjmoI70K8E7P4YrFyAerAUO1EBFLsQl1DqLzEo0C6bn72dnFkIylG/r4N2/6IUIUJ5Lgb9N0ZlV7mkQhCBk2HYc94GpzjCrLJL/QAJkTrhKwj/VkM3PrMPYIOv5NOhfL6X4/LhGRv4Dlq4/6TwuBkujGklCJ4VYP5OvlmxA9Iz681CQ0aOo3e0Ji/zpacRfQNVeuXZvotJ+fiCRdTdvlLAXeCvcDog1ECwzTA2Rhx7Y/IH6fWedStg8en7h4na5H7uiPisyMl2rW7kvki7eQqjwQZnCvfc9sRfJaxgnT8l9sivy2HmS3uBd1xs6u4CzYI1/xuCoWCOYOPHZmGdflIJrxCdaWI1yJ+AgU4TR4G2PBOvwXu+Q4IFU0b1w9mUPafjPXnGwL3MxA8On7vjr46CThuUJ/RAN9WMrYmNdoRNGz3WHXR+SbQaq5aG3bzFfu7Aq2DcsDx5Pf/5dhoegOkwtY+5FcCfUlmsRtyOKpztmQbblzW9YXwOXxk4ZWECaBh08d24cS5Y6UkRYFTIMTFznivaOEBNgK+Vz7eRZh1SUFe4VX1CVMgRicfYRSHeGF4Qu1SSj+Jp3f9GIBk+0p9ZU1O5p7jMIRuR3v+zS+MY7Nk7zrGsJ087h1Pn5i+Fvm0DvSq5WKd/5YM0dMN3YsksXFwr9iHWKYnZ8R7DRWUwP/FPDwcYMtU3Pk7i3/YbMqhd3/TmKGdQ5rRuYN/PGHsBjAK4hmhLITy8oU7g6Si0NYkwkgEdA3yg6VbLw5wT4soEpqbXzziLFfibvXdkjQqDW56BV
 CojXT4F2
 irMkQp8lJtz8r+17bvXzrYmkE6MpDggwZY8nbJi4zOyhzYIfRN0OTTiE1vO0KPuBIx4H6dbH9kQidrtqKrjkK95BZSIUzfjI0NszrhKQwpBSgKGOHtgmD0EuF3MEJ6FdeHtUvL+698EiUL4A4F6FCgM2ZB1E5Ghq/LbEo5/dh7lAuwA217Ph51BmRIrEDAD0eEClMLMARdqEYnLXEIoAzk90xN8+kt4aey8NJPPN+QA6yXqDujiZtK6Moq4/sOV393b8JrCU8rPAvx5Z5FFbi/x+YsCTTPAQs8DXb3jm5O+8KCEG3LnbRBRACO4zkXdI00Nz5k7dKTMloATnLy0J71kF2xLJpVgc79Bu4vpKOE2ziqqBIi3YoPfCIC8wRO9j02HEr3NoU2dvm82qBKjNuVLYMAa+FvnOCFFPK0dbEYaYKei8VO49Otj3GEpuPM9LULrdHzKY4YsTq4hEBevSc7hd3bpLT7KwQEhKpnX2Go6VUFeWVr2PH1u5S2CHu8UqD8B4xOVIxDaWAfnmMEFLz1UyjBFSn3rvJx6qYbGpUux1JCXwG6gPt+s3nvA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 9:53=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] perf: arm_brbe: false WARN and broken filtering in
>   filter_branch_privilege()
> --
>
> commit c51cfe7734b475135fde7076d5f8a8f55775551a
> Author: James Houghton <jthoughton@google.com>
>
> uaccess: Refuse and warn in access_ok() when current->mm is NULL
>
> This commit adds uaccess_without_mm() and updates access_ok() (and x86's
> clear_user()) to warn and fail when current->mm is NULL.
>
> > diff --git a/arch/arm64/include/asm/uaccess.h b/arch/arm64/include/asm/=
uaccess.h
> > index 9f5bd9c69c249..6ce7d0fe3bf9c 100644
> > --- a/arch/arm64/include/asm/uaccess.h
> > +++ b/arch/arm64/include/asm/uaccess.h
> > @@ -17,6 +17,7 @@
> >  #include <linux/bitops.h>
> >  #include <linux/kasan-checks.h>
> >  #include <linux/string.h>
> > +#include <linux/uaccess_mm.h>
> >
> >  #include <asm/asm-extable.h>
> >  #include <asm/cpufeature.h>
> > @@ -37,6 +38,9 @@ static inline int __access_ok(const void __user *ptr,=
 unsigned long size);
> >   */
> >  static inline int access_ok(const void __user *addr, unsigned long siz=
e)
> >  {
> > +     if (uaccess_without_mm())
> > +             return 0;
>
> [Severity: Medium]
> Does this cause a false WARN_ON_ONCE(!current->mm) and break branch
> privilege filtering in arm_brbe's filter_branch_privilege() when a PMU
> interrupt fires while current->mm is NULL?

This is right. I'll most likely go back to the v1 approach for this
series, so this won't be an issue. :)

