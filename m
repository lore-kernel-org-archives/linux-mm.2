Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 97078606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 13:26:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=E6U/h7vU
Received: by kanga.kvack.org (Postfix)
	id 96B6A6B05B1; Tue,  8 Dec 2026 08:26:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 91CC96B05B2; Tue,  8 Dec 2026 08:26:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 80D3E6B05B3; Tue,  8 Dec 2026 08:26:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 197126B05B1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 08:26:00 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 8F153160BB6
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 13:25:59 +0000 (UTC)
X-FDA: 85520888838.24.38057BA
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by imf23.hostedemail.com (Postfix) with ESMTP id 59C99140006
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 13:25:57 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b="E6U/h7vU";
	spf=pass (imf23.hostedemail.com: domain of oleg@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=oleg@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796736357;
	b=Y3e6YR+9llRE4MplymUK9/NGYC32fbFI0w0Viny+4wlh6J0RgXMXNof78vevv3H+jdAuhQ
	AmH//otdNCaYnXktmp68EKpmgUnQsshX+fF4PyF3wFZw1+KvAydmUQC7UauDlQnuiuw/qw
	YzpdkYZsbP9yHqhOSRlPrtXGDRTbYrU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796736357;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JqzOsZ2lXR79uayOq/9pCuDsfCnH05DwUJ6IH8tEook=;
	b=r+U+QSeL0CH5tKx+c4ez4i2wa0qs2nwZL0DyLr1Pw3Uvq1VTK6mTz+FCsc1kiQQSh1Qm9A
	evLLCyms2yWlkMrM0OLcPKzjg49nP0JJpSbzK//R7eWlIcd1CMBZ5Kmhplg2wBWpHC/w86
	PEmU1bU772wvoXX8bKoC549PpayXb0o=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b="E6U/h7vU";
	spf=pass (imf23.hostedemail.com: domain of oleg@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=oleg@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796736356;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=JqzOsZ2lXR79uayOq/9pCuDsfCnH05DwUJ6IH8tEook=;
	b=E6U/h7vU6SXNwaiGNGifjdix9vgvn0J7UNrneln4sIkIZx7FED6FvKFrNY/hDR5KY6Z+KM
	55Uwe/SWMVmnzwQyC/QrvDx8U7SGZmNBN0wEzZrHdIhaMB/obCJW64GulcPPwIinXdiYlM
	xTV5vvRJmuGo/I0xK1LmJ5ot+bIzTAU=
X-MC-Rep: binary re single
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-357-mcEWDp17OEe93eBG7r9SIw-1; Tue,
 8 Dec 2026 13:25:51 +0000
X-MC-Unique: mcEWDp17OEe93eBG7r9SIw-1
X-Mimecast-MFC-AGG-ID: mcEWDp17OEe93eBG7r9SIw_1796736345
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id C99E61911B01;
	Tue,  8 Dec 2026 13:25:43 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 28A7318088BF;
	Tue,  8 Dec 2026 13:25:27 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Tue,  8 Dec 2026 14:25:43 +0100 (CET)
Date: Tue, 8 Dec 2026 14:25:26 +0100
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
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 1/4] uprobes/x86: Leave sealed trampolines in place on
 optimisation failure
Message-ID: <axgFRnzdMGVST4G4@redhat.com>
References: <cover.1796692823.git.chris@chrisdown.name>
 <8b06a1f7db311994acb1e3836b5bee066bfa8db0.1796692823.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <8b06a1f7db311994acb1e3836b5bee066bfa8db0.1796692823.git.chris@chrisdown.name>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
X-Mimecast-MFC-PROC-ID: Xy8v0FHjTA5Pgay4g_Mm20xc-aj5bmgmGJHjw1DFjhE_1796736345
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Stat-Signature: dsqy6994czdf8r44tj4natwkch6kynnb
X-Rspam-User:
X-Rspamd-Queue-Id: 59C99140006
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796736357-595471
X-HE-Meta: U2FsdGVkX1/gOvv4oIEbpPQIslUdMysD6FVGhBTzdxTQ/54ipIzEN7gg+gdRWwHjMFpjfGoBb877EQi8Wot9zKFWt0iNYyQ8AXlg6DpkxZaGkZe7VbE7TyPzAJRn130PVnkYzHNdnxDKIPh83rAX3f3UJLw+pzDVZ2csACjESb/3+tS3DfGxiLnTnba3hXRAUwDQkfEW8QxjV+15Gmv/XXXj5UfYsEVjqql2Xk5ZcyoxYUQMMAGhtnYSXURpU9oMgWgTZlAQGY+pYm9E+IKq8mjoJqnqttlNJ9GuoYyzWTTIaqhXzAtzfAyflABUO5Q570quc0/odRbwajYPIWxyrmVNr+A6K43Be9oM2J+ziWE2JWtwdRTrznekgyhWJ9zDTV3+eOnLCAUi7ROjx6P+vcU32+93gP2otUpnjx12ouintuGXmYHrpMV6nePy3TroLXnghuPCGUgKx9/B99fPo4GY9WyTCfp/IU0VCZ/TxzmL02VVaq2Qi5yBcMS33ggfwk3UwWlnVMJataXrphulcjv8NcdX5Fq2HQmkYcP7448gJOeKWpz093/Cp7xhq/Je9iI0WWAt2NZKJEQMSAUfITTK2L2fV9SHg7OyKMVBgk5k77SuaNGQNtlqry6T32W110OmZBrbRYGEz5e17Vg00dAyP3HVS8kSAUmlpbIBdO3xbQy0vW38/TOBtSSaL9nw9jzx0PQmE58uaz4pm/kkhIgByHB/jsQUV8RHLdML/ac8zMy7Di4k7eajbvlVxdktO4UBMiXWHc0ik5hY+R0KXMyNp7bFXuMC22ZkbYZr26BlqNM2RNkbbu6B7bSAG+o+AoFop1R5KWOLJ2f108KKveZRm+PhhaUihF9BbIPV6zj7FtnUfzCXOOo2imxBULby9dQ0lrqXBuR1ojN9y9scD2APAOQ7SIYJwzJIYhR4H3HsH7NbuLxgAfBjik7mKVPkJGXafbwM/aJtI/Grkmo
 H4MjEWTF
 dz/duWF3ZvsMqkuB7wi+UFGX6uZe0GjOa6Cq5g72SST4UpGOn8wtoHJFf68IuL4iuPvSbKBXPg2spE8exNQLvkE41T1xh6zr20KMvRx5HDGX6Ds5hifWjAYGQpdtySQ+B4hvlJqIlfj3lHi99sCFxPLC0TCKk8kt0A8TWsfF2Zmccuzqb0eGRoqVYwHha9YqOsygsyBu5tG8WTWl4VnahHQ/YZozFFVnTz3ceeHdDt1p1dhbowyRcfcTzwvEqdh7/mvzDXZrz23RUkawcziBqhHmgeky19fCATZo0vIHRVNo47cONfWHGNNx7QqQvezEBcACL2f/IrRkHL3H7w2i6nsMzp2Z7xyHP0GZvAQsl0Hw3SreEzcCwH5ye3xaugbWiKkAQ+yldAp7jO51DG2aybl1yQz4U9GT/H8ivApFOYaqDPe/1be6u0lgrftH+99Ose3iJvyRdDVgDC/+qVf75Fqs3WDYGcmBZkIzYRnEEb11hWgRlNUiKZQLApcm41VTAOsqvnBP85rZzRiPKRynN8IF3GUuLZ0kcMP+g0nG7am/u+VC1iZhd9+T3qV6TZkRBnF8XYBOx58rAm5M=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/07, Chris Down wrote:
>
> If swbp_optimize() fails, __arch_uprobe_optimize() unmaps the
> trampoline it has just created. The next patch seals all special
> mappings when CONFIG_MSEAL_SYSTEM_MAPPINGS is enabled, which includes
> uprobe trampolines, and then this do_munmap() would fail with -EPERM
> and warn a second time.

Well, lets remove the 2nd WARN_ON() then? Rather than add a
not-immediately-clear VMA_SEALED_BIT check.

Oleg.

--- x/arch/x86/kernel/uprobes.c
+++ x/arch/x86/kernel/uprobes.c
@@ -1184,7 +1184,7 @@ static int __arch_uprobe_optimize(struct
		return PTR_ERR(tramp);
	ret = swbp_optimize(auprobe, vma, vaddr, tramp->vm_start);
	if (WARN_ON_ONCE(ret) && new_mapping)
-		WARN_ON_ONCE(do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL));
+		do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL);
	return ret;
 }



