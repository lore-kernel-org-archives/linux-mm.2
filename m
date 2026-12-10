Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D38E1606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 16:32:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hK13sE3E
Received: by kanga.kvack.org (Postfix)
	id A70D16B0725; Thu, 10 Dec 2026 11:32:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A215B6B08C3; Thu, 10 Dec 2026 11:32:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 910546B08C4; Thu, 10 Dec 2026 11:32:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 1E9486B0725
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:32:47 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id A8F001C3FAA
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 16:32:46 +0000 (UTC)
X-FDA: 85528617132.11.63D98F8
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	by imf24.hostedemail.com (Postfix) with ESMTP id 6A7F1180012
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 16:32:44 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=hK13sE3E;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf24.hostedemail.com: domain of oleg@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=oleg@redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796920364;
	b=c1fFoaeSsf8ZHxq8B53dO4L4NTW4j7hjWnea7sWmrsFqz/iX4XLHHoavVmAYfy4n4i2JrS
	0i9WREwfg7upNFkA+XeOpdfZGjntZCXgOmTluAES7832mPGH/nQCsjUA5B4p2Ca3uglBZn
	mf+3Mwt2b/99HzTx77XsNb3xqjIU2+Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796920364;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SPtih1ujodEJBRFWdFtYleTnP0Uxf6AvsHcUReYsCag=;
	b=3cWP9ej4HqbEU1sqv6VkBOXIorytKWO9frJCOd9NmrbQlEqXqM4uVItEphImOx429rzTU1
	yhCKiAZ76phKKQ8N5IILuj9N3b/70/ujsy/ID7BXl3pRRb6thMyArrZnzeoPix1x/e3eKi
	B8iZN4pD4GsnjkZy7upQfxOt9ksysgw=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=hK13sE3E;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf24.hostedemail.com: domain of oleg@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=oleg@redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796920363;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=SPtih1ujodEJBRFWdFtYleTnP0Uxf6AvsHcUReYsCag=;
	b=hK13sE3EyA4ShnC0L8og+aB10av3eZfHBX0fNkc9kWsOQo9XBz4EHDYthJ57PSCQn1G35z
	dCSGxYZVfPgxT2+dRw6CSaNML36vGEES7aa+qgAVVExG7LofdYaQM/wwYqGBl0UzKm0mgp
	9msqJukcSnOmrLwvIxC5LTmNAZWOXUU=
X-MC-Rep: binary re single
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-286-2YhlB_3jOgCkKGWwB_IkUg-1; Thu,
 10 Dec 2026 16:32:40 +0000
X-MC-Unique: 2YhlB_3jOgCkKGWwB_IkUg-1
X-Mimecast-MFC-AGG-ID: 2YhlB_3jOgCkKGWwB_IkUg_1796920354
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id ED64019679BB;
	Thu, 10 Dec 2026 16:32:31 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 56AD3C07;
	Thu, 10 Dec 2026 16:32:17 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Thu, 10 Dec 2026 17:32:31 +0100 (CET)
Date: Thu, 10 Dec 2026 17:32:16 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Chris Down <chris@chrisdown.name>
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
	Shuah Khan <shuah@kernel.org>,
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
Message-ID: <axrThqUilwoaKoJu@redhat.com>
References: <cover.1796862702.git.chris@chrisdown.name>
 <f6373a87b56071441bcae1febb9649f9a96c5da0.1796862702.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <f6373a87b56071441bcae1febb9649f9a96c5da0.1796862702.git.chris@chrisdown.name>
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: EnkITMTgO-ZJb_5QRE6aaMyKevNkzHolGdrr1XhFvEY_1796920354
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 6A7F1180012
X-Stat-Signature: w6p7um57smbmspa4n6nnde8kmn9na8jr
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796920364-102796
X-HE-Meta: U2FsdGVkX18VSpXLUlkGX9xAJWquJB7HUj5p4BHt8LoHoLgT5UXqd2k25eC5rsbTX1NMcJ+DTPGVIUsEJ94fs6/h82TtZoZ+Y6T8/hI3YuaHKjXCJo+6R6fyBPwz6WeSGXa8p95pzhjLTspX8KVtKzxZb+vh5PLrnlIX5oXNXgVZjTx1eJN0eRAyqX9kb8ZVTRaLD5pJ2O7Tr95tSlZwapoUseYSnVnz5TKXw1klEcXsalGUIAQt4JVBhX+80S01KeKOyJe52bvBhOvFHJvcDtiPGv+Cik/A5y6STbqBZ1xZN1yN6EeNCzrQzwCkw1W76BVmM7b+04BunXmFPp7lZhzi4qzJq3Zpx5wHtiJUFf1Ej1YzuQCvNrUrb971+VDU7rk1UMAuvsJDy66I5gqktn52vbkUZcPcBH9paIN2CNJMZvTMBFcKXMfOOJnW8+9CCh612tvac4BkLnYrFRwgJNyEcOgGKqLSCxOSjG53seUtR22P0Zc1pEQ5TfLL40XEwr5nzFKGc2QZsg9Vq+7Ium7WPI9ANftOjw7SIQbyW1WuRiK1Ibw2CStXvVRCSb1pSxskVulFgKlswioYWj0ylPdwbgwREcqZKwn2I3PFrfGfBNsgotpcjXfwWIRHJDsNn8s/w36L9s2+w/YXG1W6ADqfvUpzgXANIA0OAkfIaVS64q/RxM9G4F6r/jc04V8IMVvpTP6j6bYHfwa/nWS60zT3e0ZFrUBuEQe9wNuuzapymJHAsvDTnJ627WVfAF0+bxJ2BoAsLCcw6/fLRw42A7oR+B88WMj0B6koJxdzsQwJkuZny09mmhswzAXL/5XbX2iWjNvsY8w7rIgoWHSOC2tXuHuZXnIPUmnWl1CLOp/TEhMkUoXQEVcAEr+9AYbU2CoBEZKc0XsWZPTPCRXCWowygk08NFrDHix0eR5QR33gBQOcWpMrQpyuw0tF1vCx4K0PjM2pm6RB1O+8wUi
 pI0Na0xI
 7CU0rdi+SipIfrV9wFoVFQgxAYvSYpNpapYcryVhOWiwq6OB+n1O3Etu5Hra/2dqK4f0p2k/C/IU1Ch7xIyuWeSAC1vVHeZsyXlkm8inmPey+HPbpprHwq6p2dpGklJp3ZWl7g7B055LnHFa3V7W9lV/rK9O5KcnTPLymW/S2W5ynGBzPs0/Q2dWG/u/Qz9ke3PcR3ur5klLIkoDvaoPple/UlmAv1iSM2dgd9XXvY9y1Rxd21cV8xB9bBzglhKbthjzSiU4ZCqiDrKF4y9RJOOP+4vjrH4kkgvfEGDHCRQWTxgyf/aHs6iHX483bPCNsVNln0vwnXv9xSQPtEV103vdlbxwTAQS8XXRtZd+0oFPLMHEP/bSX2vSmuOSTjHZylImASWYliAvZmDgaVa+m80Vk+Z1PdTfTjlr/Ap12C547ACfswCdbw7O+cFH7pD91e3klOJFct5fkp6ijFvBJ9EMiHu6wp/5kElZkc+3DvKsffxVoTVfwqfazskv05lVvVRLz3hJNxMGnW80ew/Q1RccIu37HYvgSOYd9Io1sZaL59Hg0KeCZ9heRKICfFoVaRD2CeQKe44l/2ZvLOwGXKi/bm0jOxKaXhpoe
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/09, Chris Down wrote:
>
> --- a/arch/x86/kernel/uprobes.c
> +++ b/arch/x86/kernel/uprobes.c
> @@ -1184,7 +1184,7 @@ static int __arch_uprobe_optimize(struct arch_uprobe *auprobe, struct mm_struct
>  		return PTR_ERR(tramp);
>  	ret = swbp_optimize(auprobe, vma, vaddr, tramp->vm_start);
>  	if (WARN_ON_ONCE(ret) && new_mapping)
> -		WARN_ON_ONCE(do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL));
> +		do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL);
>  	return ret;
>  }

Acked-by: Oleg Nesterov <oleg@redhat.com>


