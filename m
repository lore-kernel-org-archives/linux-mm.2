Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0E2F2606A31F
	for <linux-mm@archiver.kernel.org>; Fri,  1 Jan 2027 05:56:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=S9zBhi21
Received: by kanga.kvack.org (Postfix)
	id 05EF36B05B2; Fri,  1 Jan 2027 00:55:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 010F96B05B3; Fri,  1 Jan 2027 00:55:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E41BF6B05B4; Fri,  1 Jan 2027 00:55:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B9E526B05B2
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 00:55:58 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 3E7CA403C6
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 05:55:58 +0000 (UTC)
X-FDA: 85606845996.05.FCE3379
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	by imf10.hostedemail.com (Postfix) with ESMTP id 34E46C0003
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 05:55:56 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=S9zBhi21;
	spf=pass (imf10.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.51 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798782956;
	b=LfVM9p8vE09UHojARK7lfmM0rjPGUYFMuwYFilpV18LMmOv0QodjSaGVu28zhZ9l1Kbrrc
	KErq20iAHzlKSNlQNPwpPYupozMCyXQ+I86uS5u5cDOvaXH0HVR1qT61IcgSaGs6syGG1z
	x0DNXjG8To9eqB92WidjXbYjrABw1+w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798782956;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pmKDaWz+nNWoWMDA08rL0kzC3y4FRSmADmd0vBNrYWA=;
	b=cLWn/tSyhvtrpBcjKv5NJOvjMFkBrmae2C21mNORgXkRCt4XuqD8NME7XUMIPeqya2H5dB
	U/Tot6YSeSo7ZfVJ9vIOvS3NJXTq/IONm0IJEVuSNK2Hog25m7yA1pxo52XeqgvD8NSkSF
	JzO7LzqZaSOMJXyhbUv2iNbCfPpFNMs=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=S9zBhi21;
	spf=pass (imf10.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.51 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-49d05d51553so59805305e9.2
        for <linux-mm@kvack.org>; Thu, 31 Dec 2026 21:55:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798782954; x=1799387754; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=pmKDaWz+nNWoWMDA08rL0kzC3y4FRSmADmd0vBNrYWA=;
        b=S9zBhi21ieRCrG8xROeTCAR3dNNHYS+EDSMwy3npnbeCA0Svuru7SrF3ylbcb63nKD
         ADb2bWa6O06mDP0fzQOSkos5B3YIOTgnJpliwU89LXRLKtsuvZtCSIfaZGMb92rtoedz
         H0zK7HFZBVRj7pH9vnXzQUoGXWKJoJlpDe6i0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798782954; x=1799387754;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pmKDaWz+nNWoWMDA08rL0kzC3y4FRSmADmd0vBNrYWA=;
        b=GgqqN7TulbUKY8EXPPzbzopOPBZIwFn6vi7ESMwPQJcG+9bOUugakDVih7d5wt29xy
         +PT5cLDFxh6USiaKI/MVKuTNN2MyqHH0wiQcEpdIVly8UtkoVqR6JP3IcNpRZUpd+q0+
         E3dVvc5PhQ84GWHo9OEiIkJ/msr0RUNcELyLPNXJXUE25e/jRLQJXxPp2fS3RLqi3S3d
         2vG8GKu8euTY+c+KJdPRwSZklzmBu8LrzwJ8m5/CAntQsj+0YV/toJMftCHT6oUij+q0
         xcDCpDU8/i8K4OlCaDG//cv/8Ldac5BOs2asvSCD+WGXJ1KTJnFhzSqx0ZB1huv3wti0
         /0pQ==
X-Forwarded-Encrypted: i=1; AL+hErHFxyD6FBak/WlAs3z2Vx2M12c0A2359pcDApaNkmkm6aRESJYVNQNlC7JyRXzeRgSw4tjgtgcgyw==@kvack.org
X-Gm-Message-State: AB4q+uFP4IgxrT+6YtTNwyy4k5F89QC1G0lC9HBt0LUpoNJ5dNSFBjVM
	so5O18Xiy6ddRmT6fEMfkK3hLiRjAk8bc10JTnk9fl/iL7fB8EAdpTN0YsFzjCezzDY=
X-Gm-Gg: AZFdTZcYVeGBE0XG7PazOrX6UpbzBVQx7w0F4/chF/S1EHTkJfKA7QPmGRs1qBkXDbP
	WJunnzAZ6k4OBJRnhpJXYtPm/DhbuKf75fDmmooyc5ScEjb+qTTcrkYZJoYDZuUdYXriXXtRZjR
	W0Ggo3cRBVAqtWRj+YyWpGbxX62kLGZF9rhCOxo/lSAIsdiL2oXMO+WapsqssqATRAVkx8gCYKa
	xK26BwrAHPw86Qf0gwzQa3cBSbQBalYU7+IQk6rA4GVTBWoblthZsRQge2CP7LY0Oag7pmm6buN
	JZBOZnLn61JZzcjUiQ8fwd4KvQMVUxxzJnjZzgivelQA79wi+KESayFr2vOcS9Tk9EO7HicHEM1
	3si6ZtMiQj4EbSGy0jSXc68fkVZ81W9IuaKVCpbRgwlU5zywHjcQEoHYKtcopleHr4dAfjlorX+
	Chy1NS/pD/bIq8lAJ8SCeHCyJm7/6fagWkU+AE7LSlkVtb47Oe7EgcuhnIguggb79JzhdviUOk/
	yym7raE4Ds5O7HTlkiVCyX2ay2TIjvvD7goSgafbHx7BE2KQEZRCOB5LS1Tkk/Rqcn50iWxy6sF
	T5xoxgOeJZGNHNL8eJ2wNZcTQqaO1oYsl1IlTn7LBW08kIRRzVX1C3G5a7QXoPsL6YjMSzaj/HI
	Ai6KgQGvTkF9/UZQmMFOxrDsfJvZBBAYcQIt5T2LTB/4/WkOTxBm9d7P8nTtzHue8OByKZLUv+E
	/fYLRiRKGY0ZaS8fAVJUifE85fZ9F+xYov2d9VPRV4CpUNuc8B8IlaqdK9mfWKPfuMpR7+7taWu
	qpkAPjYkP7xe/u3f4SoSpqdwg0uu+IM
X-Received: by 2002:a05:600c:8708:b0:4bd:ac38:3db8 with SMTP id 5b1f17b1804b1-4bdcf8d62e6mr489444125e9.24.1798782954213;
        Thu, 31 Dec 2026 21:55:54 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::c00])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc96c7b69sm338379225e9.3.2026.12.31.21.55.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 21:55:53 -0800 (PST)
Date: Fri, 1 Jan 2027 05:55:41 +0000
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, x86@kernel.org,
	liveupdate@lists.linux.dev, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v4 5/8] kho: expose handover status in sysfs
Message-ID: <azc_3fgOq6G1aJuJ@chrisdown.name>
References: <cover.1798561164.git.chris@chrisdown.name>
 <b8f31add18c9bab438f4f74f848b2fdcfb007fda.1798561164.git.chris@chrisdown.name>
 <179856772924.942462.14275840306563670068.b4-review@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179856772924.942462.14275840306563670068.b4-review@b4>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Stat-Signature: a1huetio3ae939augizebbik3xdwf5tz
X-Rspam-User:
X-Rspamd-Queue-Id: 34E46C0003
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1798782956-766326
X-HE-Meta: U2FsdGVkX1+6ql3PdXUCr/smFKRmEN1TbggA2aVi7ICXA5C1qTnVjnQIrQ8OJ+WEJgLzaDDfIPwYU/tOIVioS1rgtuAc2z05YW7g8ifjVOqljKJJ5KbmtkjQ8EBShJC+Pov4OBwi5lbql5apTIOrWtqIXbuxE+20JtrPYFWrYe0elJfKRmhLYpc7xxpU499QdL/Ns7aI9goBMxgx3Mi5cvUszWJqYtK7jlympqsz4Ht4zZBgqy3pmWS8Ji7iAg1FSyO6kAA1UfVsxWJ3shRhAn5BZGTuc8184HqG+//3BwnrJFNWIZS2Sr8qkOmzolQD2yxydO9IP0ec9xU+PrcKC0RiY33uJ2zJRAPbbF+8KO87oaMCwVr7WP70AxXgbmnS/SjQdHOLNbEmqbTK4NssU/xIyP2/L7nOiR5i+lROYKR0nWfWxjFx2fU65/Unc1AkOe89XV6luKChbW2nrAyJWRncACzRlYHx7gTJwS8SDTMttcn+71XNUmYT2ZK4zkMcT7zJ2t1+ia7ImuZQB/aXcKZFU5Kj3mdQGpPbPboKTwDkccijvO9q9ieDx0/4xWvzXvO2C9XV4HMTm8wW0DjG2OhN11tFRn2TeoyQjSi7iq/kFbpynuIn9EnWkXMFSfXYGRYh+RF1QTOc2GBf0xJxLx9xfPEavGdXF7UxlHAo4WpF0pgeaUAWcx13eaHHHSXyScNxUny3al1dnDwenUv+PEck3Fg1IyVWsxRZuhZ2vQXKjBeJ9ZJBtivS75VwvgLqY2PQlSU1TDMfQXhgAZJqD15vSUc+MSlkVc8wDXGJ5mpbe4PPudMhMi2sLn2gvX7rfaEfdi+cw2nRYU5+alnZ7MJVbKiW6vT1pdVhE2OXC3UUJEh9KjaUKsXOkU3hPe5D6CC2ZTGVvyNIeHltP5S/zHV86i+OjgWpV1KRG51dzrkoAsMHmt9i/y3hz2GqYXBakT2OAjuVF7qaDXUAcxt
 1SO3ZX59
 Bed5flAem4DBBY7l35eKFXSN5afZ/01jNUAfjd90CS/RMnO91Wph7rUL+427+YRoM+7RI8/7UNMZRwdRyM47k1g5rDEO9rxwAUzMVAwIE8J5yGhXvpuAlPnaEd9Qw0zfKr2hNyR8a0kqSSXUUtoYGb6xIDfwR34LazBPqQu8tjBjhK2EzyLeDC9NgMpXFEaswdq2fs6/A7RLAUXPo6ZFGwd+gWJpR5dkPUhRPyFsZRP5QNZYnBOtlZNM5g6zDW/qzqzLUFXrrDw/kgrhgZReVL1/sJnDGXQq0dCdr+QLPGTfqSPx2Tke+WCFschys7c4EFilEgUrUEqN1yqZaeejcx6MPuds1gpLBxdVda00eiGtx4aCgCnlu88oWEwTyA2v5KMP7dZ+k4Z9xX+clIyGK2uXaLyCJMEtvD6ifPG//Q2RKkwm6Psq0jcXvhq/2G4KCGMr91vPuPUPhPKSQhFRiLXcitccUbied2Hnv/t+j/Y1Dlo+aEOjkoON/QjLTtKIrdSBZyVVFYXurCcURuZtAqk272LqecBVkn30Qz3EdsOuMq/hDI330X/zB+JJ8IS2DgIWLNS2Oe0i9w3XiXgs6Xm7u2E8O4QSuOC1JVUDpwxoqCmqgLO2ywpE9FilcefsvwQe5Mc9tfDHSrsp3Sn0qXxaQDGnSKf3qShqdSokPw334vArq1xsYTWR1vP6P/KF+kUDx4mpFXUID738u0nPs7MP1pQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Pasha,

Pasha Tatashin writes:
>Let's make this a bit more defensive. Only skip setting "failed" when
>both "linux,kho-fdt" and "linux,kho-bootmem" are absent:

Hmm, II wonder if it should only skip on linux,kho-fdt? Take the following
example:

1. A kernel that uses linux,kho-bootmem (eg. v7.4) does a kexec with KHO
   back to v7.3, which gets both properties.
2. v7.3 then does a kexec to a newer kernel without KHO. It removes
   linux,kho-fdt, but doesn't know about linux,kho-bootmem at all

I tried this with your version, and the last kernel reads "failed" even
though nothing was handed over to it. With only this check at the top the
result seems more correct:

    if (!of_get_flat_dt_prop(node, "linux,kho-fdt", NULL))
        return;

Does that sound reasonable to you?

Thanks and happy new year!

Chris

