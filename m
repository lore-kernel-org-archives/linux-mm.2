Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D4F20606A32F
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 16:06:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=F27iYZb6
Received: by kanga.kvack.org (Postfix)
	id 916356B05B0; Sun, 20 Dec 2026 11:06:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8C6C86B05B1; Sun, 20 Dec 2026 11:06:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7DD1F6B05B2; Sun, 20 Dec 2026 11:06:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BC1596B05B0
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 11:06:23 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 404A4A90CB
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 16:06:21 +0000 (UTC)
X-FDA: 85564838562.17.E5CE95C
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	by imf23.hostedemail.com (Postfix) with ESMTP id 51BF6140014
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 16:06:19 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=F27iYZb6;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf23.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.48 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797782779;
	b=eOQkR+OiqlKtCu266kc1HtdLjTADoiBu4QZgXn8imoEZM+cbvV5KLfk53poEOUAmIxHR7d
	PYbdEP9FkssRabf8AvNRtBMVFqzmXvQs0Ts7DDDATvCC25lvVgf7aM/0Ol/513TkJZCklO
	J3Q4RbVbpopKRiNwdF4ElXVJbBy0ic4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797782779;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nPzvX/4SvvZwPu3FTS+qB0tOHxjPNMY76q90fmcBli8=;
	b=jvXSPgwQ6Mwojwkek9idoU0uqWVXVW/TDfBKFF38sAqUIeVDK/vv6Ds8Nd08zKActCxPjs
	ktvBHKPi6Ml0WRoYpY8xuieOLc5tdJ/9wWI5U1u2vTEnv2wn13sX+K2V24T88OflmrpRpF
	xlyv/RRynd+/OXf0S3E5ADlZT+Sm7oY=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=F27iYZb6;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf23.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.48 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ee39ea767aso1425013f8f.1
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 08:06:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797782778; x=1798387578; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=nPzvX/4SvvZwPu3FTS+qB0tOHxjPNMY76q90fmcBli8=;
        b=F27iYZb6FdtBQFYUFof1XIEp2tiFcZiP2EE1AQg+cZ/obE+uvLFQEwhDzERO9UzP73
         C9oby51BNxYhW+VxOY/CwYixLZAU+m88O/rD5eBjMoWh7q+lq9tZeSRLf7E0Lrhy7lYf
         pFEAlr9PVvYP74/ALhm7J2ORFkzrL7fxMBkPw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782778; x=1798387578;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nPzvX/4SvvZwPu3FTS+qB0tOHxjPNMY76q90fmcBli8=;
        b=uYaozWEg3leMZE+Z0lj4u5jYCzWgSKwgqA+UG/1TSOo6CZ04NoHaQDAA23tv5t9kIG
         Dy6QWssyPrs5xgOIn8anXXH/nQ4Y5SdjcECQWY4H8iQv2wiqh7ejiAMmjUOTolhDvbVt
         fnPq1hOCQSQztgmRQXLkoDCTYhAOKaN954ALeyQe51d8sNQtdm2wbJWGkvWARAb7h5CW
         pRuyF5HR2yqre97PtXUYHxOBLJBMCwCOaTEGfUV45ZROAXZy7wc6lNZY7N4/GCERR7+6
         QiRnJEgSZHFaCLEHIQt/csXH+UvF/tZ8Aat4ZJkl/jrkfYo6h5ms/Jlt7lMipfKQEe5w
         kqow==
X-Forwarded-Encrypted: i=1; AL+hErGvFcTLDVTO3Rye5MylCKY1C0bvftLUwBlW8jDejhmSb6Jq/l1A9W0fPK0l421/pRoVcdFnOi7a5A==@kvack.org
X-Gm-Message-State: AB4q+uGl3mQliWFEwAGmvL5XTzuVzCWpIy186Q08Mu45xX/AuY0TpkA4
	EU9IxG65TS+I6jeSE7ZWj7WhhPfESC1akmEFUdCWkXn/pzW+qHsiIIlrkmc1pTppPKo=
X-Gm-Gg: AZFdTZd2CeoaKYEsAHOC0CD727N8R9cyZod27szioMf4YJ3xdhUyv+ysRPbThovO386
	Xo8ALsHmgzbb+mgspakrbYKX36LbUqvZoOz3jImCM3fMTP+rgBBFRk9BPECgrGsoK008SeJ5bJM
	Kv9pIFRX6JS4GD8XAHY2kM3A1ZLE/qCpA8wHlI5jXZN/Jq4fhbJcTIy0mAOsR7UhTh0W5cdhgNP
	rFRgNat4DxsmZTqnXPCZtmWgW6jVzclaDdOKNguEIVTkvEDrgOltXbrcLGoZalUxIRXQivWQobA
	1juwzCeRa54LSPQLfhumZ625SoQNPB3weVJxZapTk1gYnZ7N24v5mzeA63P8WHK6Vqh2Rh0kS+e
	jV9vNZy8/e0P/NaPKwNTW3CQdpAAbJ26Ln7S8u8rQEFDDdd2sfUTpCn6TpS1W/aVKC0D1J2GBeO
	QnXxtZCPB3tBUQyb6ZzckFXdq+itRofs9lkU2xxU7hGPJWeE+NwTPJp5XHQcHnjLGYEcP/9IcfP
	3ux2ib888zicRA1+6Tyd08pWo3FNQGTiFKUej60OLZG4PxWfnCd6reKBY26ng69lQzav90ZcR6Y
	3vklsuG6aTT3BPjxsCKsiM2MUnpJms/MllnN3Okkd6X6uyyONaDCIPEkDqDt0Cpiyx3Gwwsx3hZ
	5NkN0hkcy4FGSiT0C6hDCpX/lfDb3q3x0oK7R3D7A7oBNgxyWPV83B9ctAm+RTvhcAwpVFWpcF/
	QHxyM+aMPRB0rxLXBozCxdixSlNMNM3K8P1RYgyeSCVIkW2R/BTgGIawODscX9rsVxvd8I+PoOP
	LXq8GedDInIJl4/92oEr0nOPmdt/HFXo6zrw3dDFuAoNoMsL5e0NwCB8P+u2HrW
X-Received: by 2002:a05:600c:3b95:b0:4bc:155d:bf55 with SMTP id 5b1f17b1804b1-4bdb28d2bd5mr74693415e9.26.1797782777845;
        Sun, 20 Dec 2026 08:06:17 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419f78sm11317806f8f.31.2026.12.20.08.06.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:06:17 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:14 -0800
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
Subject: Re: [PATCH v4 1/4] uprobes/x86: Don't warn if the new trampoline
 can't be unmapped
Message-ID: <ayf89obmuvTrW33B@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <f6373a87b56071441bcae1febb9649f9a96c5da0.1796862702.git.chris@chrisdown.name>
 <axrwVvcMM0ROzTFG@gremlin>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axrwVvcMM0ROzTFG@gremlin>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Stat-Signature: m31dp3zkqaydho75y75kfidanxk35n36
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 51BF6140014
X-HE-Tag: 1797782779-106296
X-HE-Meta: U2FsdGVkX1/Ucqkn7pYHZf/C+QSEgvI9G/0D8vyGHcPqWe16/uHel/pkrijH6OnVvd7aWbDgMdc/yuiObSVG5GPiC39N2zrHGiOxq0hwWxorqgs2RXhIHJAvH+UnbF8m2B8Z4sobOu1fyavsZ6jAIh9EKOm1TBWqTYBRMRpt7O0v9AItTF+arGGMtidFye8vhfSwpT8vG2G5oLsBktcYeoIX2co+D/oDHiNZJKyBSK71gaVcbt/xtv+oEmQ61K4Itb5cdqdcLh7eZFX5iqog+aTbEBPJRf2F1Sfe/Yd3K9ZpC6THeDffrZX72TdUtVxZZjPDoP/wW/dZaVUErICBIYJRgMSGpMVYdUb4IxKNNkzX9VRSwB/hQpRiLBu+0+YhjTBaqFw6EJ/6yJFjZtNlz7Bh1hPJfHzkyQMHbRu2cF4q4scQ91evnSvby3BA+PsZi5/8DTsrMZerxBHLTV6MOnlr4iNE2ABub3Lpnb2Mv+HuEQ2EtvF6rd6BMYbkGIZ9oPu2AXg3kGTovTHFxBeEZoA8AMkWdV5i3MrkjSxzFInK0HdL+Rt1RErVNGtHEome0kAeVrr8zyHqpbOCh/zw9AiwdqJCq4quE5TZV7iBjmBPZF+cGBDJmJNy59366MWmMmfv15jC+IGYqngnGdHLnn6BzlWrB2DRcjH0jKbslY6QRwtnsstf0VZPk2TJxIxEH2Rs8oMAQGT3kiX58fY5ZZ7MZQ7Iog8BcQ+GCWyJSTjiQQuNAZBhHButnZom1T4r20QyoU9JFbpN6hjz74oSN5VSKl2q0a8CvnAv2uFkbvgEeq3Fs8WKDc/+ghgRcCDd7lhTcCKHeIKicRziOwu6/iPVpkAJyyZA1qHEFX9b/yKbFvaDlIp+BjgyFNcso8XtVrpdqeMn1tWkVVr4SvkKM9Qw3GRJffHMY2dBEC6Rq8LdzkQ0+hWrJi//qYNPbPvekP00IQFrSPFE95m9Bve
 3tQtx2Yc
 inyGQSWVAoiQwkC77AcZEFAgZGCKUBJtYn4oazY795GJWMn+iEAHlsyg8RTrJaf7MgLL2S+WRp9lbTSelyXr+me+QiG/VqAM5bosuSTaRNoSIsx+BwfOyqCNuShd2h5JkkfSumKcwBx/E+xff0L5nMSsGqkTJ97HQFgKMxm4m/dny1estObvnQqsBtp83gMyVThDirxvbk3BXGMHaHEciX/+eNa69hOsnb/kkQqo0JqBRRmzkLZRN3fMLCczv+/JSQe86wd4JQ7CddhF9jItgR/WhSSahx35FXIUSPJeeNVtgjp4OUQTxC5vrlQP8QHHcRlcaffwi0w7GeYqnTQ9wqsAq0ozvSTcZkI7nvAjSjXPHEVMyxlqT4ciN6nw/UKSM957rckv1w+VwUfdApaBdnYRupTkPyYBVWF/QhmSt6Jc8S3Yt16SASZUaQnvWvXepnS0XiNTH2gaYyZaEhRPnj3VkFEWnw5EWSicq682nn4tQBFTvZAf0mp6gk6RXm3fLi2bDEYiwv0e1vanMfr0CcYkhnGCoS6cBt7eiXKz29LaG++1ovpCJceclSD8trrMm3/f414QzjyasuUKysyEVduDc46ylAg4XxeByec6RBdNPPu21xm7O7k6TGnrtbq3/FM2J5jFLfu4dt/k=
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
>Really? The commit that established the WARN_ON_ONCE() is commit 07c308eb2bcf
>("uprobes/x86: Do not leak trampoline vma mapping on optimization failure")
>whose whole raison d'etre was to eliminate a leak.

Hmm, what I meant was that the next probe in reach would pick it up again,
but yes, I agree with you that it's not ideal.

>This feels like a lazy fix - honestly I think the series must actually establish
>the invariant that mseal sysmaps was supposed to have, i.e. figure out a way not
>to unmap if you really want something sealed, or if it's sensible to unmap, then
>don't seal.

That's fair. Unmapping it is the sensible thing to do there, so for v5 I'll
leave the trampoline unsealed. It isn't sealed today anyway, so.

That does mean __install_special_mapping() needs a way to skip a mapping,
so I guess I'll add something like a no_seal flag in struct
vm_special_mapping.

(Oleg, Jiri, thanks for the acks, and sorry for the back and forth on
this one.)

Chris

