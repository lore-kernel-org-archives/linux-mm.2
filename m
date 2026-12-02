Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 884FF606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 01:58:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Hazxdehx
Received: by kanga.kvack.org (Postfix)
	id 8EA156B0609; Tue,  1 Dec 2026 20:58:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 89A886B0618; Tue,  1 Dec 2026 20:58:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7622B6B0619; Tue,  1 Dec 2026 20:58:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 4C22B6B0609
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:58:29 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 918CE1A0175
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 01:58:28 +0000 (UTC)
X-FDA: 85497383496.19.AE05FDD
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	by imf02.hostedemail.com (Postfix) with ESMTP id A49998000C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 01:58:26 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=Hazxdehx;
	spf=pass (imf02.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.48 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796176706;
	b=IPcCuzMGkM7JER8XX6/qVFeI96JScAwiewS8Oobx0scwmrTkADM1m48YrAKHtowYDwBJTw
	eYvB+8OkPsNNIUaAw/vDgpNdDZRH8mO8SpeS8RQwFft4+5ssMbmAuYGI2pJMh+5/iRSY5O
	MPSs/kLkp9XyM+PafWk8zEa+SsZ+x2I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796176706;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7IVnEMyK2RrdG0ItosV2qrrOlm1GAPk81FljeLUHlhM=;
	b=PJSLcH+0vn0KSvf5SDBB97cEXxAR5G57IEtcaNyTnXPRcPsPFfB60u6Lk0avxi15bSMWbG
	1NI7WQUt/aSMoJY9O2DhC2G6FsIfW9Vzp7OdXe93OPAqnfsJO9n1tys2rFmPBcSHMol1x9
	VOEgTkg9wiBzsk60hOiaLuzGg+GGi+o=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=Hazxdehx;
	spf=pass (imf02.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.48 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-675617e81f9so14674790d50.3
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 17:58:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796176706; x=1796781506; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7IVnEMyK2RrdG0ItosV2qrrOlm1GAPk81FljeLUHlhM=;
        b=HazxdehxJ/V4ZcFYqPiLTmTzsmsqmxZeDQcyZl7k4tJAQbdPp3wiNmpPNh6l4Zr+F0
         H+e5VPDMmsJH5HqgoNond+/e8rlGYy8eP/bc0TCoedTQWCrkU5+BmgDDUDUqAXhV0Xza
         BCoG888FZzacnn9jJZNdVzMi6GTYiNKIFNJZc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796176706; x=1796781506;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7IVnEMyK2RrdG0ItosV2qrrOlm1GAPk81FljeLUHlhM=;
        b=NzJZ07DoTozgIQG5/ajgvzKDhIeXeEI+C2m2i0fFvgiv6I7h/SaIVdgxFBzTvvMgTo
         +dz15wFgh0M33WptDea0WjiVLyd2Neayno90Ro7eLhsRtfoZZxnCqPloRiUe514Pe39M
         OU2/yFeD94Zep2bzBWSTiVfVk6JRj3d2JnmCf/MxHI6+99EY0siyrxTVWC4DfMBT1U98
         4rPN1Lm76/Oqt3lgsQnwIhT0GKN4zQ6FpeKys1aL1hbNY83dU8jDyEN6a41XoMhJvhfl
         noGVsa4tgMydvIz/agaNL19xsyiD+BqyHDDwaMMHy6LIh+MAEBNuUoh5g2nPcFykNivd
         56yw==
X-Forwarded-Encrypted: i=1; AL+hErF6DigcP2U+/mnzOsxgvDl73RVbbX0Uy068WiKNSRKZRKJsYg1m/Emtup6vMnqwXTjbiZ1qzw1b7A==@kvack.org
X-Gm-Message-State: APuU4Z/bbkga6M5MQDHiWfflxSZB4adaWJ6+ayY4RfgzvMp/5T/Fssva
	xQER1qaINK1yad7y9hXS328SMLxrTCA3wpkR1NsCDYVcwrUZVge58ekc8BFgJg2uONA=
X-Gm-Gg: AZFdTZdr5gPn759AjhD7jTVE1NBN5EeHZ/c5FSJuwp4BVy5/zSnNyTSbsa/IwiaRe96
	C6vaEo3coy6fdUl9fTLLoRzZEddpmT502xTJrinsywUUbpe+U5dWf7UU/MXLDFDimY2vVCgTWAc
	aOzI/cib0jcXJXAU8m9C7E0/hAtF7guwGRu5FlO4bPIXwM00yfGJGd+KU1OFkCw1YNX5GNc0W5o
	E5et5tX1dBBIb7qjszXL4UM88Sqb4UGFIy2IC5dfzGohrUvwOxRduQ78OUqD2NfMrmLw07jzHkC
	+QzF6pyjrBEzw1BLdFYjm9P/FttSNWv/PPcNc23ckN8/1r4bRU+kwi1qdb8DBARYYBsljvdbL0j
	lwzHcnOwkUvfNieOjA5iihNTszm54jlbIu8PLopBNG0hpejQN0D7bZc5/6SYaDVLZ8wWlS/k3Zt
	gavw4D3GzWt3m1JObYKiXrniR3JkXKHK9of+yqelDQTbM7HJihaxHxffVzSIzP6NHeytNbcQ2h/
	3o+5ndzCZmsZ5iuoAnTCR9k5u8Fxr01OT/UCohbBrHzRl4Zrro0ycVICksRfdQ67wThOUW2vV43
	7xgh20g5daFyvSD7FGwvCFO32n7bWK359PtOoM4+ItmjCuDHn1Q2Q9caM8ngB/PisfZ6JtxMesx
	9nQozh8iUYvK6aI/iKqToRQ9NH9hYuHWjWXhwxm1Oog49TsplpCVH4sWJRIdWbyPcAqc5XQtpfl
	x19fQ2cxsJ34rcF7Y3w5H4SUnC8/bneYJioj8xG2K8G+1CcMth8TCDwe6uOFDn0OyfgeF6zBBID
	3o4zLK/6BkBO2/3lJ+IGBc=
X-Received: by 2002:a05:690e:408e:b0:67d:b16a:d97f with SMTP id 956f58d0204a3-67df43cf2e9mr19984330d50.16.1796176705692;
        Tue, 01 Dec 2026 17:58:25 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df33b8352sm17207683d50.21.2026.12.01.17.58.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:58:25 -0800 (PST)
Date: Tue, 01 Dec 2026 17:58:23 -0800
From: Chris Down <chris@chrisdown.name>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>, Jeff Xu <jeffxu@google.com>,
	David Hildenbrand <david@kernel.org>, Vlastimil Babka <vbabka@kernel.org>,
	Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>,
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Andrey Vagin <avagin@gmail.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>, Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>, Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>, Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
	linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, x86@kernel.org,
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v2 0/8] mseal sysmap: Choose system mapping sealing at
	boot
In-Reply-To: <aw7kfyJGeLQft7Hj@gremlin>
References: <cover.1793718940.git.chris@chrisdown.name>
	<aw7kfyJGeLQft7Hj@gremlin>
Message-ID: <aw97PxiftNHJG413@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: A49998000C
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: 5rafgsdgsqxf4idn6hb3ode9dugrqmy1
X-HE-Tag: 1796176706-57609
X-HE-Meta: U2FsdGVkX1/2Y7ZNmj5GYl1q1epL9qAQS11XhF93jUqdaEY1kW0WrEE8ilNyucxsOxPBFT42hEGe+1UXpn0/C/0S6it1qfoqWspMMRebl6MlKJRuYsXIuG6aQOsNEzGS7Jsh506uo3f1+D0b5Vv8LnbdJNmHrKGw7W1TS1K4Uc8jyN+x1OkvoR5anU3mO+N4z3o01EIOA0PZ5KGe6oaSd0t319xNrAihGwm3RMXaryKA0awMc4XkBmn70Xu289pmjV38QbeC0L513twz96fznrHEWUk9z3F9blcpgu5jXCMEAxFFFPfRCdsWPyBXsCaq6uqxyyFjraICHaB3liVuhw+7Ju80omacXGF/qdmaTuEiW1SGTtOd5/VodQ4eG1dNrWVmDG7rArLqNI9FoUrir6nqENrwh8P1CSf/EiZ/ZQtwCLClezAsSFrmLAQA/8GuGb21+3T659m+R6cOPiG86ZUs7pxOUnRBAsET5ySOvLK34HhIw0oLNqdT7/6bkb70TK6Ht/64EZ1DmzEE05LuexAx3A9EBZEdICkZ34aKLJxkJzU0G9mJ0JhRDuiqikufO9Ljd/Nk/AlK4g9o5OG4b1GM+9uDQ41nHBk0JypxS4TobYSoSheBRNwyXUKFoU/Q9bh0IXdQeA5X1XHxgXswN/uEVs+V7eY056ATfWagNhPjOQnUZRO8jCKhV1t0eBIqWVirNCL0Rxof93rtgiakXQdXcqqJKSD7dtHVGxma4wCE7D3yUM+748yKTdxakJOTc6yuSsZ917zn3t+JLw2/p8CIVY5UtpmLzRztuIPDS5jZs4zNrNyJOn6A2kKgbQUGLzGKdAE/k63lkqooRZPhA23WcNr8zC6uQAWSHRMYD8jlsil0NjQ5sg6RgrUdzQ7/JscO6267h9GbdmUME7u9ka4oUMMWZmXz2gXmlgsSb6BCnqS/FERNVNGnCZpRoVwcqhqj+asO79JxG5ZsWA8
 23mmcFIR
 pJpyKiZ4CE2qu2m5MLkj88lXsw1eTFiJpxgQIMhbSs8YA7XT5CA3i6lpUOySY9PTbxmW7PjsPfsaMLFR528/wd0jwF7UZniMifC5XF9WrMI+gM50B0Fwxs6e9YSkaFky/N7V0WYJ1Jn7QdHm2quTMaBxU4Jcqhuu3aX1YpdLrDZtLpcHvfI9Ky5E96zXcA2MEe4MOAnMhCL4R9A4RZoJ2W7y5zR6FHIYqC5/rro5Q9UKtiBTgpYjyrpCo/S0B+q1QHxz+GYIhd5xYJNCbSo9wAmALeHOZ2J3E/qio3NrGEGqEmo754BDZG9bPayOupSm0YsV5FQE2EBb+xUZVw9UQ4YN+WQAeLWR38WAIgBirjWa03Bsir+W7gAkvMi0MYI/X1Hgg4o8cmhKlU/qz6SdcwhJyxcFpLrsf8BsaYiocQ5DKlaFHZf4rcM8wp8qvoVVB+ByA5YnzhAbAcH9foUtE6QE0Fp75FFdhB2v3R3ZvLfJlm+wi1DjsvZd1FaL8KVdaUo02FlxIf7BRUSz4Hdkk1nuNKyWih8Tn7PHg37n7wvq1yYI3W5/y0G/0HmdegDpZFTg+I7VgFOy6tRn32XjpVfni71/7hxXNdxg+CmuYVFf8GkXi1k1dzcjKFnSYL8QD5T/toUNt8nXj810=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Lorenzo,

No problem, that's fine, and thanks for taking a look at it.

I'll trim the series down to the core, with the cleanups and the
selftest rework separately, so there is less to read when you get to it.
No rush.

Cheers,
Chris

