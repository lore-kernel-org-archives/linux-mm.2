Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4F04A606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 16:31:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dlCr4Ftx
Received: by kanga.kvack.org (Postfix)
	id 76D686B05EB; Wed,  2 Dec 2026 11:31:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 744936B0611; Wed,  2 Dec 2026 11:31:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 634B16B066A; Wed,  2 Dec 2026 11:31:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 354866B05EB
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:31:38 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id C6F9B1C3AB6
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:31:37 +0000 (UTC)
X-FDA: 85499583834.16.1D5CD66
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	by imf14.hostedemail.com (Postfix) with ESMTP id BD832100012
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:31:35 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=dlCr4Ftx;
	spf=pass (imf14.hostedemail.com: domain of jthoughton@google.com designates 209.85.218.47 as permitted sender) smtp.mailfrom=jthoughton@google.com;
	dmarc=pass (policy=reject) header.from=google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796229095;
	b=y9ds2UIqTgsTCcwEMT0B8Y87REiS/VWk5u62bfUMvk8w0YyAqGjO6ze+WtigU8Vhdaz9Ds
	+rTnCmHC/qghqD0s0x8/H0r9krW3LZk4yNZG09x3ka1gsTIIdMDY8HUeyqW8N97s5K+c3o
	Ep6Hs+LBrdEAvdiINhrk9+N7smNr5js=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796229095;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Qfb9HHQowGLzjVeSZ6H7/IYWPjS3QUkBXZL9nttuUck=;
	b=MTkgVZPNfwNGAw5ZcQuhgMAcBzHJViUC+LlbBh8EwmqOADyePtT8XW9dy4f+sidNybUKl4
	+je3hza/s1GWCmpU3ZF03gya87qjlPwxUU02o74UegSQDgP6+Qd8Y5WJh0mMC7QYCwszfZ
	uNTQ7llV1TPQ9p7doThQM82cUMTTjDY=
ARC-Authentication-Results: i=2;
	imf14.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=dlCr4Ftx;
	spf=pass (imf14.hostedemail.com: domain of jthoughton@google.com designates 209.85.218.47 as permitted sender) smtp.mailfrom=jthoughton@google.com;
	dmarc=pass (policy=reject) header.from=google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c51bf011392so1000883466b.3
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 08:31:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229094; cv=none;
        d=google.com; s=arc-20260327;
        b=r3SQH7k7OMjYvzbu27koVJXQjUl53ScnI27s1NavYyFK3RdvT6HK1RtQPYB+xZ0+zE
         KRXkJhnknC1vvGR4ATlLRUXh4t28TsP8RL3aMSpa2Kmbg0QOCaJtW60A5kEMMkFg1Jhs
         0sDhDIiI8DvhkJLhDZ2OII2CEHronaTqZ46HtKNssh3PfXL9AAnvj93QuaRAeYQG34Nu
         +zlTB1h8b7Cheent/0IPGYl7MI01QvsNHQONc0zX9D5mK9rMfsOvQzIVaHqc44xeCQSK
         gCP3KUGn4qpSAyfQSMp6KkbOPSEmEIU2Mfr5Kn17YB/JsixFFELDCsc2M8LOVU688ONY
         0qLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Qfb9HHQowGLzjVeSZ6H7/IYWPjS3QUkBXZL9nttuUck=;
        fh=jwbtpEkSXhekDBjFV7FAVCFZRuktJ66T1RC4xH5uNRI=;
        b=DkaTOVe5spwA3eP09m1sHG/oua3EWlYsTM00LLxhOKBBcjk57tRepsyXvphrLh9vVn
         bPTeur8IU0s9KzOOdLPhRi78gIVC3UwZu8CdLt48aGFsZy8YMl7XLOGeFD0lQlNTJAnU
         AOLpMP6070VbV8ejyHzShDdwTOVhuLDToARtdROFQSSyo4zP6Qq9bEKrQ9FTk4iogB0M
         Rk9hp57iYIzOffDl6diGOxrRm5eIwqmyMuFXPiv+EjNasvVD74ymCfEHbcQblqZpMBgW
         0FSfXShxWFOfzvT1K58eNsVLEzJSQ/9NcOnwfOisqZbUpesoD8S4/og3+/XrThFUzc2U
         fwlQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796229094; x=1796833894; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qfb9HHQowGLzjVeSZ6H7/IYWPjS3QUkBXZL9nttuUck=;
        b=dlCr4FtxV2bp6Y26EpBAt3y8XHZ39N3TXH9h9tTqOAuEtot+flwNYsDzm3EeqehztX
         5rd75OtxYpyez8rA+LJLVj10hI1bqev/TYbYqbSgDgFdibBuqLLJj5W++TsZyGic3qsU
         dF8NrV1oDNYjWK4YQnJzgAdJowMqORIc1/+swuq6NVN+XCu/NYNsvxZJxRG08/Fu+R4c
         HHZPiXoeDQwFGZ3HhJ3BfTSHITO5RHMVN5nPYnxue6D0Xrss7H4I77TKTCHGTTQ4JeeF
         UAZeOXSlSnX5VHGxJVp/BvSqjqhedRFR2IKTowqTj1mwuKxEI4ATGtRgvlnTW54ooGmz
         CSPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229094; x=1796833894;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qfb9HHQowGLzjVeSZ6H7/IYWPjS3QUkBXZL9nttuUck=;
        b=uVPA1DIuyKw+9YY2LtF4+C8UFT0WB2K9QoI5mON8Sxm67ZB/Ha7RfdO1U3SiDJ06JV
         v+h5cHvaf5a7ZQ7mJvUwd2HDLbOVsoxL8dD+k/dsf5O35oqkQFwc/VvE9s0pIX6E0nyy
         XDERTVESx5qxtBQmG7Kh0JIsfCianEC2khXyD9jfd2ER+Ta49pJLpLZu4JK7MY01mNcv
         FIC9uFaA0djXzpfPJ3nidwpHo87/EI3HeyrHZa8a+PdcmwL5xfmEIw24qHgSQgH9IKLg
         QexSY49irUelfG+7ZWDUSAih9jhUlrAYVKXsDFSdCNTwSdpJhxvFZrLw2AsAOJlfNn0v
         n67A==
X-Forwarded-Encrypted: i=1; AL+hErHkWW5gs+od10Ecbt3Oy4RHhRQV3r6ODmlU/KqrPod3RkBtgUjRCuIEXIatfZKGX2LKPq7D15hxxQ==@kvack.org
X-Gm-Message-State: APuU4Z+AEjoenn3A3XI2JsV/pVJWy1w06T0WHywjqUyXXJYoW3QpnUlc
	5ZWwWrfAZNJhDjbSTZlWfZrFuDPDuJXN/PgIpsYeYfZpvmX0wiPddCmabSlEHwPtWpG1XhLu3V1
	pegGQ7fxNFrq/PKQLcDaREcvgcaPX9vysN0pjEz8U
X-Gm-Gg: AZFdTZcrkjLtEpGWOFa4Rn1Mh7d8b6FEdoRzbVoNFQjgx06mSs0taDV4y60RylruAhF
	iKt9qPVslxc3z/hA0BSwEoCecIbiWP9UI817Y08gR0StzVe4ZkrsbF2EhFyqEIH3HGIdx192lvB
	f4PNjueIDxX6wdGO03dN7l9WhhgJSvmpNX32g+YNbQZ6072QCLm3Vf4FXh+8Wp/vUAf1meSf4WY
	5huPUxQIQMBLaSPoJTZmhcfn5w4quf25TLTjOl8BKttPRYnA7ihPmdD38fL6Gwg3P7qsvgdaH1n
	wmBJeJzJ9d0mKnzPUSEemqgLoU4ey/NiOO+UWSi887lNFdVrHThuabkqf3AOso2mK588N2YgpMA
	GJlhlZ56LA2IXHxSHxD1ZHs2pvVz9jYLTLnBKBo4sAX9hJsyIidIGGG889FstrhtzRRMcw24fP8
	9U3DTjyJDoTPjJ0lg85HcGV9BA4MGRy5cYEgWevshsEPAk9NtyZD0s2xXxtDm5OoSyz1WkMrXxc
	bKi/YgT85HX0aywXEyC66SsKtP4yA==
X-Received: by 2002:a17:907:3e28:b0:c41:7e99:c6c2 with SMTP id
 a640c23a62f3a-c513ac99405mr3465982866b.44.1796229093630; Wed, 02 Dec 2026
 08:31:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-13-jthoughton@google.com> <aefad044-af59-4c91-8b38-89237392ef64@kernel.org>
In-Reply-To: <aefad044-af59-4c91-8b38-89237392ef64@kernel.org>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:30:56 -0500
X-Gm-Features: Aa3M54oQS7w0Heyity9UJMp4S69cBzFqeOLfKo2j1KCm6uehEmXFE-ZtTfarWAc
Message-ID: <CADrL8HWvH1C954Z7QS+CM1cBdS_xB6=8nfRMkfGZoG=Ly65m9g@mail.gmail.com>
Subject: Re: [PATCH v2 12/12] uaccess: Refuse and warn on unchecked user
 accesses without an mm
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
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
	linux-arch@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: BD832100012
X-Stat-Signature: tus631cuswusn1b37icgstchn3speti1
X-Rspam-User:
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796229095-744005
X-HE-Meta: U2FsdGVkX1/WmEoCTQHxkXBNjO0w5CkAyj41gbnyGjlWAP1TWt5jsd6fhETA4sADEZvPKWVo+HNualEJfYXdLEktxEQx+Uh52gf/CiouuhHwyOPjco5+SybjOHv3FJR3yQxj4vpc2tCh/ENf04qkE6HPOQSDZTqWcynbYG1QhjS8XvKctDAOZxCfyYjks+kbgRCtErBuQA5ajJwH/2YdqGoHHPCHi2wt2CbYRWGadKxNyIr22bRuipGASJNbZg5lNPwXHGRElJKXKh/a0Xc+c/Lz5et3LuSsdqppxyxh+VasmU3Wq3AUN5mJJms2h9I3WplVLIJxnCE0DHi7sgWXQyaUyVUjrNMnk4POHuRs1s4kIm0RWHZ+nt9tVjM11SI0/3tDuS4I7ARQbV0wu3YCC77CZnzjb0D/kL88vZdojSapEU1vVvoAZ+A1EkYNZKu/B6/KwPtDfb9iwij75qlqn+zOHsrVm8TUjtOW5Ow9frbByxMqzDqmyqx41e2eKfQ87PwHp+NI2Vb1DwaaAk5riBxuavcvdMOR9NjceTLFf2aXIKiEff4lE8mYFaxnDLEiNJyqhGM/DkxcdN5Uv92wHHhBuQs5U/c/MepSVu3A5FJ222Vz9orPbqityoLznhwHfNrNnSEP/v2qlZth2CvXwZpu9mtxtRVUW0sXeJ8F6RgRyfFC02Pe4ZbS2sxZCrF+WL2bu9yOjptV6jmyMrgez7dHL55TabKIxSzQBosKUiw5H769Bhu6vKvkrvGk2SKppnqkxUi9q5/7d1Ud6jSIAXQjy7V9J7BYE83YMW72w+mqgV3I3tGs9O07WAF5u8Vny4NvbFx+TTmRD7JMo7aRJr0lkUPa4ePkVI8wDCAMjrEluIebJC+Y3/FF3CpmwBd7RdV1DpcWnVDTvhiQ9WkyQzfCdf7b23uNzZh+g/P+Fso9R8q0bhUTTiHGEbdDW09aiR1Ju58BDnHcndaCE8J
 BozODxFh
 8NOQ+GBZ/Fa0RU2sTReAZ4R1EmKMnJM2+nlQtkFJRIU82lb4/SthGozAbnqtqrhF+jdUDfl7wh/hLrspr1vH2onOtivNBehVFSb5SfsYsa+soWmZt36v4WyRTw6eFeIB9elcpQFctjNgPAKZuQTjvLl68fd+1aQaQaoH5nSSKn3iO1ikeb4zmTd2pN7XkNXtXOFZaxPlbDuMYTs7tzwHKTcHYLTu7bQdrZfVb3lFunn4xSotpSHme0BqndADFi7VzEf/MZik7gf/4jovBMbG8P2eswFUYEcXOMU7Tyn1dwGi+WOAwS0n8gi021cXVWX+YPUtNtytsJR5aHUXPN3bu3JIW4bQpmQPPulsZNJ7rgyh3LBpC5ch1E6gMSOUh34zxZ5IrBto0dgiS7qpqLrFkjWK/q6z04VP9wLIjiWhJGIL/kDsUwMyYjDiC+5lQ0q+tuDqzxIhIRKaZLPfRKk0jSswEPxAdTarQf0evDkJrRDJQUVETeIjRcEi2RWkSLUnV27M2f3+XJiw8hr6DuUiOaWlUogkbNFglc8yN5vBUbU4GbLq6zvzkYQU7kzBZFToW8Qbs
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 11:10=E2=80=AFAM Christophe Leroy (CS GROUP)
<chleroy@kernel.org> wrote:
> Le 02/12/2026 =C3=A0 03:39, James Houghton a =C3=A9crit :
> > __copy_{from,to}_user() and __copy_{from,to}_user_inatomic() don't call
> > access_ok(): they rely on the caller having called it earlier. That
> > earlier check may have happened in a different context, e.g. KVM checks
> > a guest's memory slots when they are set up, and then accesses them
> > through __copy_{from,to}_user() from whichever task happens to run the
> > vCPU, or to tear down the VM. So the check in access_ok() doesn't cover
> > these accesses.
> >
> > Add uaccess_should_fail(), which combines the NULL current->mm check
> > with the existing should_fail_usercopy() fault injection, and use it in
> > place of should_fail_usercopy() in __copy_{from,to}_user() and
> > __copy_to_user_inatomic(). __copy_from_user_inatomic() never called
> > should_fail_usercopy(), so only add the NULL mm check there, rather tha=
n
> > start injecting failures that some of its callers don't expect, e.g.
> > __wp_page_copy_user() warns if the copy fails twice.
> >
>
> Instead, shouldn't we try to get rid of this unchecked user accesses
> completely ? Linus started already to try and get rid of __get_user()
> and __put_user() completely. Shouldn't we continue in that direction ?

Yes! I am working on this (Arnd suggested it too[1]). From the cover letter=
:

 - Patch 12 adds the check to the unchecked accessors,
   __copy_{from,to}_user() and __copy_{from,to}_user_inatomic(), which
   rely on an access_ok() done beforehand, possibly from a different
   context. This is the path KVM's guest memory accessors took. I'm
   preparing a separate series that removes these accessors, as Arnd
   suggested, after which these checks can go away. I've uploaded a
   draft here[3].

  [3] https://github.com/48ca/linux/tree/no-unchecked-uaccess

The series itself is quite long and touches callers all over the
kernel. I'd prefer to tackle it after this series. :)

[1] https://lore.kernel.org/lkml/32fad21b-5bad-4640-97df-ef0f638cd9e9@app.f=
astmail.com/

