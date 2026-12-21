Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6C190606A330
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 19:55:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=rCGWGmcT
Received: by kanga.kvack.org (Postfix)
	id 6C7C56B05B0; Mon, 21 Dec 2026 14:55:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 677876B05B1; Mon, 21 Dec 2026 14:55:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 566E06B05B2; Mon, 21 Dec 2026 14:55:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 1FCE86B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 14:55:38 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 846B2121655
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 19:55:37 +0000 (UTC)
X-FDA: 85569045114.18.F81FEE0
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	by imf05.hostedemail.com (Postfix) with ESMTP id 9161910000A
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 19:55:35 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=rCGWGmcT;
	spf=pass (imf05.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.50 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797882935;
	b=BXUH614AVLFD5GHmFrL4foXkclTIgbASDsDy6D775PgtxUxluYDDl9jwXFA+xT3aWepNw7
	yYxVckEdETbtjf1CED97HkmHNqYt5/lkE+F2enPcGxiiDXocbOUY8D4NzX72RMbLE3vfdX
	I4QBtE5/MpHseivcOHcxaXZi/RcyWBc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797882935;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=v5X8PK0ZiWZEw/h+6rAApMP/YjG9+lB1TFhrGrg9LmI=;
	b=fKApywLxBj4sB95vhY9ev9QpzOTdKiA/44/yCQLrk5N0bBdO3hycIJoq3+Q6UrYkjWI9JJ
	mA2YBvIENETCoprBPAwNyusYVEkPeD/oX+ObafO/4YZ0TPx+Ye7wUQX+J+iT6xvYOnkBp1
	a5rjmC9LSDam5KZMaqjfE1q96t5L8vQ=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=rCGWGmcT;
	spf=pass (imf05.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.50 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso867335e9.2
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 11:55:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797882934; x=1798487734; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=v5X8PK0ZiWZEw/h+6rAApMP/YjG9+lB1TFhrGrg9LmI=;
        b=rCGWGmcTqAvI8uQ3xizKvhPGvyyQfbfyPSgHuO5u99txaqMpiwbAIs7ct58ZFFTYTS
         nT4WJ7FZY9N4g6JIM636sO926zPUNf6SIPr2/SgipaNuVEx0WYvkJ4d+TzemCuWHb9L2
         i/9j7VPCUEU0h6PUJgXZMMvYlt9ss9Llmdpp4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797882934; x=1798487734;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v5X8PK0ZiWZEw/h+6rAApMP/YjG9+lB1TFhrGrg9LmI=;
        b=nVWBMrcxDBRTEFfRfq+3K3q3WAS/6H2NcnS09Y3dFQf/mixgithw6edNCLc0r15r+o
         HFKw30UL7PownqD/HDbJLkqj2JOEAweKDZXaabpzMOD0ysoIvTw9keUX5qP13yZv0tpJ
         p26gRlkGV7uSXCjqc3Zt4d3s+wXYkA92/UQEoVO2Ts8eOWZqo8lkYTnCQlgKCnqPyUMW
         gsvTGhUQGxX6/deeg0vTQ9XdqQvUBOfx0/i/V2CyIySwvdTc4Z6Ls7ht6R/qdaZwQdB/
         38jMaxfBFIzRI0yEjYqZvUSdBXFj0ezn9PUd3hdht5vJErt0v2Cepl78nV6B3D5HCzwz
         PE3Q==
X-Forwarded-Encrypted: i=1; AL+hErFKrGViW8C088NMIKfpOZtBq40mAoraVgNuay+iw62kbSUFq+2CFsaokQdhnUyzTbeKWWAItPfLhA==@kvack.org
X-Gm-Message-State: AB4q+uG2rbIlh/umrZAxDANfhMjBCQYSoziGV220xIAiZRttO+mrwD3Z
	waYr40Blc1ENaTiW82Rt0/upfDerUvZKMY2Wn+V0J9SRbbqduxYEvUj6pbnVIrqbVXI=
X-Gm-Gg: AZFdTZcgXo4tpMfBS1Q5EBBU0iP2h5JElnly2EPLQNSIZIRe/dNCgk3V5lBYSaid67f
	NmOzGSadXTa0KUHlBvK/uufn03uIrUQY4InJgjqosoJTkN4hv9475FNy90IiTMCTdMIzI0uQz+8
	ChKXjJrhtI1PFM5eWo6U/Tq8E4k+J4yA4ontxLgjtRz5tvseuVD47k10WkClMRXOqcg+27bxNZO
	WiSbpRO/ZwvQ4m16XHzqFGTq0J5x1pW8Vhggeyl72TZ5PgZKxo/yTworFHShKtSN8Ma9UgnY4Zx
	07hYzWgvFk8OvDympsRLMWP+JS0rhjCx66hVoQAyUZDVMBv2fqkwW/nrl3gkz/u1HH81oCb1Xx/
	o1EVzpzHjKGd51OY/gTOwzM4w2l294Lxnae8pR+DQiACmaaT2DnhBMokT/hBR6xYmzZyT45hEvw
	Mjm9aglCSZet7H3qPn94W68QZiyOUEdeKlOZd6GA6hJb2f0SPwn1L/tNymsLPdZ7TcvX5opnGQF
	YgJzDHEDME8UTiiJtprc0QekFfXN9Oe1VLQ0U+IvpYE0foTUP7DSUyMcEg4hlylOGvIb3zpAkkz
	U7kZlTdHRELuMBV6b1ZY9hu2/kkDVpbW2KGw36moApr2nu8RkfLlez1QNBJDi5qPmN+TrnP39ag
	lil+elebuehWqACTgYRN5eGTK9WmI5b86DaxYGAdWRUtPFGUSQlG/VdrTAFE5Z1pj6jpJxDJW7e
	+tyJ9lQ9oMEPnfYeNutVtDu+s++4ghkuSs3SiNeUS+n2PIZ8ArwCXgH6jsowlMdpTZ8P/lyTFhf
	VJJJe+2zw==
X-Received: by 2002:a05:600d:f:b0:4bd:b317:22e5 with SMTP id 5b1f17b1804b1-4bdb31724cdmr107000935e9.3.1797882933769;
        Mon, 21 Dec 2026 11:55:33 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a00::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm219896215e9.15.2026.12.21.11.55.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:55:33 -0800 (PST)
Date: Mon, 21 Dec 2026 19:55:28 +0000
From: Chris Down <chris@chrisdown.name>
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>, Jeff Xu <jeffxu@google.com>,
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
	linux-security-module@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, x86@kernel.org,
	linux-s390@vger.kernel.org, kernel-team@meta.com,
	Jiri Olsa <olsajiri@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mark Brown <broonie@kernel.org>
Subject: Re: [PATCH v5 3/5] mm/mseal: seal system mappings in
 __install_special_mapping()
Message-ID: <aymEMILQVNwoKht0@chrisdown.name>
References: <cover.1797787473.git.chris@chrisdown.name>
 <212de1ec48fba19e9e4ecad374fd2fdbe263ec7d.1797787473.git.chris@chrisdown.name>
 <sashiko-outbox-282073@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-282073@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Stat-Signature: ed6jrdeuhpsjx49bwwyqnidmybcfqya9
X-Rspam-User:
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 9161910000A
X-Rspamd-Server: rspam01
X-HE-Tag: 1797882935-345112
X-HE-Meta: U2FsdGVkX192OZiZs1ddK5Nv2/Tw5RoOyTZ9QMoR9V1AfDo0fF+K14zim0WoBFzzhq9E4fRvIcayQxlgCzbVOwWddp+WTGOQJSn6zQzevfcZR4okqlomH2k3KW5ijGFaVL5ijjA6AcVK9QUrjp9jeIZPhTUJCSTf8LcOI8Byi8Zd//0Mu2Cv1TQAiEAgUYgWpYK5U8ZSeXWYjZhJTNbXdPgCcRAAOs9QTHqjahH7xFGnzy8oCcL4CiGP/dCYNW+23JZdrmN/ZpGAImks2WKtoL28nihYn/PWx9zYoZuHTafxIegF/3n0sNUzqNKYcpUXw/FjwEjiB7+oXm6Kb9mKUOHf07p3UYwnKzddE4MeivwNsH3Amh6xEi+UfUuRGzTz+72lMWV5neaI7r4Xgxfa/LHC70jxDRfjqEplVnSozTlMUCv9thrZt/o1VafvEupB2AaejNDBUQMkQewuKr0jgmJcDLjifSegqZDYZ843BH86w6J84GOTKa8n9qPn8nPeVvszXrBwIwkm88+EIxwDO9IAJ8YX/930Ne2PjKUq7i0F/AbqLCmswO+8vWzOPATzXpGD+DZqg/YQXGpeOK5uWTy4FlVLRTRZMM8rKVOXvqfVkNdvYdIC2wqQpxVdFmy47lpZVLTjWJilKF+0CJJPdIhGUIsTRlNLg+ruEO0ApEqtZwoq4Doy7a95ggP1BDQeUTUPv8XNn1ayIpjDSw7sWaLoPK4URRnXf26+w7kBf5bT7DiD2owVRb7fmqEH93un4mN4zU6Wy4pjHApqr1/kDIFAmuxRbZXPAAv9LD0nFOt+FpkuJnwrTf7lYZ88JHYkYkid9fpWtEMpOHQEmJssEulSaB9+NokwqKukqrSrodHvjsridVFONt3O3fludNqp2R/BFXNLag2flOPghqp1FUruPxggB403+qCh6uo075PX4Kb8VHhsv4EmLVbnloiuVRea+ozoccX5wYwNDZC
 N2McrAb8
 fP7npOAIPihqImXzDRBgKN20ZEJl56RGbiKeqKGrRdcGwZ7Vg+RNhwo0BQe/10E+QXmJkLXXDPgxP+sbZVX8qmgWqD1FnatrGW+b74zs4+pa4BrwX0htkslIwRJ1Xz6qhIDVz6cP12BWZO7pySwWP2HCAiotZLeJkUI94lps3XvBvSbNrDEb5N8T2lTcDBhlm+blkKs4nS2zAm3LWeo/5re2+pnBRw73BHF4Mwf0HrZggtE/gE3MUGRAshL68QOtVaI67xLZZWmfvkjY+kpkutS8APnBZUsRrg5QzTL4yG7sNkGQBU8drltKF9jXXCuhmjpOGDYe9uMlRNhaMgTdl0s/+bTnnHKnV8ZAoLgYBIhj1qheli9UaIhK9q6HFsL/040mtproMq+gVK/16nJJQXn9ZVcK/sECliPuYkCLCGV6KP0/mhS2xuGFdquWzMS7Kn63SedfjUvEGv7+jkDZvVplfSNLSQHUnX/fDEHZm/m8UsqEAfW03ROr5IHPX+O49hRBkJ8T3ZbSMKoGsfTpnTJpR234LvqwBbEKZv37DTM/e9XPll3NbIsqxXxwNsD83U5bzuJS1TzHB3HDDxnFrLJKI+0ctZ29eWswfe/2iemEbcXHB3Yp90RwoialNII9Lo3OWoZwC17H4itGpq/rtuHxVHzkdamGbPVlImKzW0jbLW8dpWmQsAcMh10MFt0k/AaAXWFGNoE6bweg/0uRejVFVYc10Ua49vNbZZq2cUyvb9rfHMr9rBCj3cgbvo1BQAHeGfduTM7Pz/Xg3tK6hbgnseg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sashiko-bot@kernel.org writes:
>Although CONFIG_MSEAL_SYSTEM_MAPPINGS depends on 64BIT so the branch is
>dead at runtime, this violates the mk_vma_flags() bounds contract and can
>trigger -Warray-bounds warnings or static-analysis failures on 32-bit.

Right, it's dead code on 32-bit, and neither GCC nor clang warns about it
on i386 even with -Warray-bounds forced on. Still, mm.h is clear that a
bit the bitmap can't hold shouldn't go to mk_vma_flags() at all, so when I
resend I'll add a VMA_SEALED mask next to VM_SEALED and use that instead.

