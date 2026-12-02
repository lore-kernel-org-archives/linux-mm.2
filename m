Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A2C15606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 17:45:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ALKTtNDM
Received: by kanga.kvack.org (Postfix)
	id B20A26B0652; Wed,  2 Dec 2026 12:45:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AD1AA6B065C; Wed,  2 Dec 2026 12:45:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9C0446B065F; Wed,  2 Dec 2026 12:45:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id F3ED46B0652
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 12:45:33 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 64BAC140429
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:45:33 +0000 (UTC)
X-FDA: 85499770146.20.D2ED0B3
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	by imf14.hostedemail.com (Postfix) with ESMTP id 89058100014
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:45:31 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ALKTtNDM;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf14.hostedemail.com: domain of david.laight.linux@gmail.com designates 209.85.128.54 as permitted sender) smtp.mailfrom=david.laight.linux@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796233531;
	b=NSZbOihjJqjyBOVDikJfn4zpFfqtyac8t3RXqd/SLJqTI0MjFO1KnrZdeopjHk1SqCU6PC
	IdO3h6vxI9zAyqiA8tKgYDSBPqp8B1oOaf5qKSY5HtaGJIMcYc/ataIcRufNNenrGpGzT8
	ErGMJH/3AVinfpSpqjjTqa3LBqhpQnA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796233531;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/HCnfct9IyxqDpBPd74+CXnE4R6N3C8fwGo026I2bCI=;
	b=cTbvQPeSUbMYi7no+3Qh/GL3RoTZfkl9x1pciAL+Q44uXYtRrts+EUgjYL1cMVVzec23dg
	9YyHhJNkvdRdCbi5OogBNufTyFfBN/DMrv0p+keR3EA12KnWIt+VY20k245J7yyD/f/8sD
	7yUHQrU7rLNuDnihvUQMPHkiT0VJlzg=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ALKTtNDM;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf14.hostedemail.com: domain of david.laight.linux@gmail.com designates 209.85.128.54 as permitted sender) smtp.mailfrom=david.laight.linux@gmail.com
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso136138415e9.1
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 09:45:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796233530; x=1796838330; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/HCnfct9IyxqDpBPd74+CXnE4R6N3C8fwGo026I2bCI=;
        b=ALKTtNDM6ao2m+aJuRBL1gh92i57NbSTTJQ0gsHMn3/pdBvXfFCAo/kbsT9THJXMd9
         pns7n20OHw++Dt8w67EaWIC0Qp4vUe9x0Tlc8Fs+1JIVLrEA8jql33b8R36o10GQDfPV
         mDFuNL5NYaRwrwhKnwF3VlYTWVLnxEsHcKN0TDWzoktSt8FbqheXfL5rIKJRbJRxUkat
         fXyFt88nobibK1pospbLN3A9TZPEBB25jGpuMx4ywRNPnaa4UUVKSwer/aFwBKcAd1Bm
         7QjrZ4UvBWvhiXxwbTYMj+b3ABNraRoHPvjh6Z+ETpm71EdS8/gS9R2/o41pOgA6oo7K
         XYNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796233530; x=1796838330;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/HCnfct9IyxqDpBPd74+CXnE4R6N3C8fwGo026I2bCI=;
        b=bBdp/134BFwn7+4mKgcPbPanNZTd7xLl8VJ6reuiKR/Co50InTKs3/Qtv/FR4IYgSl
         ka4J8bnH18EIDXDAVrmW4jcTwpnlkqaiuzoMzvh39ejPiMnACvJwcqK9Cy6GD7Yw/50G
         9EqnjtJPchGPMq6QxI0Y19i6n/RZppK1yKeGjADCoGFW1UEj98heso7v2w+vuVisGgaq
         I8p18Jr1A9l3sTJJMWBhjDZuVkOHfJyeqZ68lmVw2TBo7twfOVx9Rh9HcB316HYGg/Gn
         otkshBjdYybmkGLa6mZWKf0shmw/HEPkqQ82fhHFE8sGqNQFHYnmqxe8kQxvtyjQQb8q
         wG2w==
X-Forwarded-Encrypted: i=1; AL+hErH6gP8Srah1b+xdAlPu2YavZ2q7oXBmPUDxROzncTIYbkId1y3AGT5UlpJ1+EbeKjELosHl6B8c2Q==@kvack.org
X-Gm-Message-State: APuU4Z8aTlsZntYWOBTjq0sShCYy1DoIAw2gAvRdYr8evKdgEtAftVxe
	sXYA/yIA4qtWGP8I1EQT9Gn9RO2hiBDju7a8Bbx/FVeSU5sU13+jDNzT
X-Gm-Gg: AZFdTZfgOi43BcFOb0fP1yrost1115M2ZH2vP4HRR4eajObe2bDGZMMz3+dvrQyDe+2
	qtW4iC6Zco2Q+E10odHg0GvdZxqFO+4meiBCKNzYzjS46yO044G47UaDlEWQqB49nbGdzHwOytp
	ztd89ZchdDnIJT+nFNvsUD942dk/tpmYweZ6lpyG2Z83IQmj+NUPcHfV5G8zn1Rc3kl5IKtBRdG
	oYttR66AQgMMxuMXh/wmwWY34UOGra3FwGi72d5xKcTTrgJxsgO1BOD+UVGpNdcC+Sgub1BKGQW
	AsL0alRfs41mJ04YDLSEMkyxVq8trnsiv2lOZldcXrRDublbCUjRp/SUhjjG/8TQxhblHFr5/mN
	mh3tN9t8XWqLHUVY7G6tC4kaJa/B+32BNb2hIjzGjfpvaLjmGkYfXu/FMw74fO2Y0YC+iVmzJ0x
	1xkMGg3z91+KISLfU7I7Y4eACivkP27FfY3S/lZ+2sMN2r+jGhaDN6b9WnRO+IhM5TtH98a0LnW
	IwWHggBFbUeLRi9qmIDr8BeIWhGyR7jH25PI95gH4FMlmLojb2MHoKCu6tT8FjSXOElSwCwVz+D
	RC05f0LgHDY4FFX0fJ9D+apJiOtif/ksPiP9AtYnMKtcMkB1B8SuChcrCSHNTcOT
X-Received: by 2002:a05:600c:4504:b0:4a1:9078:911 with SMTP id 5b1f17b1804b1-4bb888284d7mr841005575e9.31.1796233530119;
        Wed, 02 Dec 2026 09:45:30 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0032c82sm4056485e9.1.2026.12.02.09.45.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:45:29 -0800 (PST)
Date: Wed, 2 Dec 2026 17:45:28 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: James Houghton <jthoughton@google.com>, Andrew Morton
 <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, Arnd
 Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo
 Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, Jens
 Axboe <axboe@kernel.dk>, David Hildenbrand <david@kernel.org>, Thomas
 Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov
 <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert
 Ou <aou@eecs.berkeley.edu>, Madhavan Srinivasan <maddy@linux.ibm.com>,
 Chris Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, Dinh
 Nguyen <dinguyen@kernel.org>, Simon Schuster
 <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann
 <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Eduard
 Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 KP Singh <kpsingh@kernel.org>, Matt Bobrowski <matt@bobrowski.net>, Peter
 Zijlstra <peterz@infradead.org>, Arnaldo Carvalho de Melo
 <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Steven Rostedt
 <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>,
 linux-mm@kvack.org, linux-arch@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org,
 linux-btrfs@vger.kernel.org, bpf@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org,
 linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org,
 kvm@vger.kernel.org, io-uring@vger.kernel.org
Subject: Re: [PATCH v2 12/12] uaccess: Refuse and warn on unchecked user
 accesses without an mm
Message-ID: <20261202174528.6b8c9ee5@pumpkin>
In-Reply-To: <aefad044-af59-4c91-8b38-89237392ef64@kernel.org>
References: <20261202023920.595207-1-jthoughton@google.com>
	<20261202023920.595207-13-jthoughton@google.com>
	<aefad044-af59-4c91-8b38-89237392ef64@kernel.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: bwytccirbtxs6fq931ohwy1ntyhzojsk
X-Rspamd-Queue-Id: 89058100014
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Spam-Status: No, score=-4.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=no autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796233531-614270
X-HE-Meta: U2FsdGVkX18/T23lbZ4Qan4YkDuv2rM1NbQNhaFmD+I6nIKk58GoUa7ZXeWGiSmmgk0HLKZMdT1NAOYxY7Enzpb2UG/GBIej9JydykfwmPWLlTzAJYCKOWvqNellZH5RHgnQR7IXQcE5fL43lSgvUqe2MEO3kUO52SdpaMiNHmbgOR4DbR208PmSxvCSyfXlMvuxyscRms7pgvf9/Biwvn1gEjHzLdVrFhZ6eqyeMHwLmlzUkIO27WzpBrBsvM3tXVwqvMuHz/OrzIqvEHyPTHe0IqW0Cid7e1uos0cbJZ4GpMhBdxC+rdKPZG+BV5adz2JDM1DZuCoqWteHf+Zg8/VulZh531S7LR88iYXJLdXObhhfVDCMe0GUgeNVz4VwASK5qLVn7m7GK/XKt5x/FFyy1NmAO1DKGSeu1yNKjIk3AXf0r0oFldfjIDyJ2lMpgvRCN2OJGnzKH3aYMqr0X/ahlt2EQ/u+qTG8kXBuhmjfwyksTbnYh6MllNV8MWx81FzPGvtSDLr7hyvk6Dsh0jAr3Xju4+dgU9h5lfetBIa/D7eVW6BnvbYd7kMipPfhsn1H1ma038y1ErvMCE5dJ7tfMfEJ/OMP9tASnLqY9BpzOXzgZ/PqH5ZTheT7I21IRVJORETLQQ6Qg4xhF/tRyZiZqwIRiiO9Ki27hax52sjrrlYJ6cO4nPHym57sHValXJHazI4MNBQ1bjSE9su7130mNugVbWoHcbg2dyy5wrVTFjq2BwKOPRnvXfA/4jXxGrRxYUSpnF0hhX1fDfmIwj/7u/1YWMwAKWezfzc8FiNgMayfb/Eo97JSHCe5zGoik83vHPMDH3Ar3NsvOGCht/IkHAsSAUNcG7Qg054KwbROr5xHlFtom+l881Xf0AoRcPrgdjSvrJGGCpLMhiZKkFqzIsbDObS1c1CtQshSBZ1fDV+mR9sWVaTdo8dV0dH0jEQ65wQisS5tMDcbbRF
 2puVvrBv
 IbHNV7M35uQC66uXezNIMSi4bFY0/+Pgh3NRTZzbyP1jmOx4GYypOXclOpsTEaxy1nCzzj0psojR8GH6/v1oMLRaGjA1q8P0iLKPKxJqpdh4UEJmgIqizOEhRI69vi7C/8wYStpbRx+nuhxThE+MkZfYDPMuXEuR69nUKUjoNxOpvxbdL0pzu/1kkjmIXaAwGobt34L+yKD2Qxoa/TApja/zghJ+TA6j29jsrfv8P7IT+45myisAx4aEMEwpPKxJJ3fF2Ky5tjPLd6zvlGGMKRiU9JwKBe2sWP7fhvhELwR5pSTt9aXBiyZSPFzDA0MjJbV9mtB1IONH7Cdpuub2FMLtekzvbh98d+aR48yAZ6gbmY2PIrSbBiOgFuBvWkWcYlBqVcpN9TF88Ib3NH7oBurBlrH/irQXTAmMUQDKcX+1arC59FJs2Z55gP/SH7XHYo/wVxZKpRC2k1hBpbsZ5Zjx7ttpNwO4VmDhP+LMLRpot8TdCTfm15lIdzZH9lAWEVSzq7BsqxPGhy1SzkHWiTTro++d2rzJimmpx3Fi64xHe29zTP1rK19+57ZwFihR/DrSbKiOFlH9X9Q6YVwvSa04PV1YjE9iLhcEqbY1MXF7TbMvpMFf7VcblcN3GO59RKRbjt4/Hy2pU3vfHlLSv0jQask2UQyTCK+8vMWBuJc0/Ge4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026 17:10:38 +0100
"Christophe Leroy (CS GROUP)" <chleroy@kernel.org> wrote:

> Le 02/12/2026 =C3=A0 03:39, James Houghton a =C3=A9crit=C2=A0:
> > __copy_{from,to}_user() and __copy_{from,to}_user_inatomic() don't call
> > access_ok(): they rely on the caller having called it earlier. That
> > earlier check may have happened in a different context, e.g. KVM checks
> > a guest's memory slots when they are set up, and then accesses them
> > through __copy_{from,to}_user() from whichever task happens to run the
> > vCPU, or to tear down the VM. So the check in access_ok() doesn't cover
> > these accesses.
> >=20
> > Add uaccess_should_fail(), which combines the NULL current->mm check
> > with the existing should_fail_usercopy() fault injection, and use it in
> > place of should_fail_usercopy() in __copy_{from,to}_user() and
> > __copy_to_user_inatomic(). __copy_from_user_inatomic() never called
> > should_fail_usercopy(), so only add the NULL mm check there, rather than
> > start injecting failures that some of its callers don't expect, e.g.
> > __wp_page_copy_user() warns if the copy fails twice.
> >  =20
>=20
> Instead, shouldn't we try to get rid of this unchecked user accesses=20
> completely ? Linus started already to try and get rid of __get_user()=20
> and __put_user() completely. Shouldn't we continue in that direction ?

That and the abuse of those functions for accesses to 'dodgy' pointers
to kernel memory.
I think bpf does some, if the pointers are dodgy then what you read is
garbage and IMHO you shouldn't be doing it.
I think the problem is that it allows arbitrary code be added at random
places in the kernel - where nothing has checked that the types match
at all.

David

>=20
> Christophe
>=20


