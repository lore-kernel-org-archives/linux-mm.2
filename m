Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A8A99606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 23:36:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=OjL8vAgb
Received: by kanga.kvack.org (Postfix)
	id B82B26B05B4; Mon, 14 Dec 2026 18:36:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AE4FA6B05B5; Mon, 14 Dec 2026 18:36:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9AC256B05B9; Mon, 14 Dec 2026 18:36:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 635E76B05B4
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:36:22 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 118A8C0E2C
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 23:36:21 +0000 (UTC)
X-FDA: 85544199762.05.E854838
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	by imf08.hostedemail.com (Postfix) with ESMTP id CBA64160008
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 23:36:18 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=google header.b=OjL8vAgb;
	spf=pass (imf08.hostedemail.com: domain of torvalds@linuxfoundation.org designates 209.85.218.41 as permitted sender) smtp.mailfrom=torvalds@linuxfoundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797291379;
	b=1LhJKsVmJoNRQ2mhnWoiXq1rbHRQJrt1nNfZNbHLC0WEWdIX9mgVq/Qn+YpGB3/uEbrAPp
	ZJROWm15p7u1n37qOr07a7PWG898MfcJFnnv+5ltc5CXP9kcjIXNBcNSUJsiVEsnLIumCR
	SYvpC/Xsj8+MBw+82AKsn0YWZXNakXg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797291379;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Qq26lLNci+pKOALdj0/Q6cJ/U8AsBOFOH9tbK+lN/Uc=;
	b=aM+HVwEzvDwl2WxFwDeg1XJCUea/durNUuR1Syn5uLhrkh5QYymyJK6yTMJUtoowgkBLpy
	a663TTBrLhky79qCGt02HDhRgX5abHAEOL33nqkCEaSWDCcK/epGRfSQHPgJDDenZY7CmB
	d4hgm6EUjO+icjhOGh7AoIFa9EVD3Qc=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=google header.b=OjL8vAgb;
	spf=pass (imf08.hostedemail.com: domain of torvalds@linuxfoundation.org designates 209.85.218.41 as permitted sender) smtp.mailfrom=torvalds@linuxfoundation.org;
	dmarc=none
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c55410acdb0so25460266b.1
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:36:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797291377; x=1797896177; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qq26lLNci+pKOALdj0/Q6cJ/U8AsBOFOH9tbK+lN/Uc=;
        b=OjL8vAgbOOsoXWYJBH9wpC1z1VvZI4aZwjdVawcv/CyqS8o+F7j490fERYdqP1w165
         iPnnhLt8+RYQEzCreeMzLOXxIPIcQmcbSpAGWk7/vFfk8pjHbl6aF0//A03gh42v36LO
         0mrh+wVOllVDaLcArdqVFhz5cmFoePm4Q65a4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291377; x=1797896177;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Qq26lLNci+pKOALdj0/Q6cJ/U8AsBOFOH9tbK+lN/Uc=;
        b=BFZ4hGoGhIB4A1d/gdnN8JbFHjbfcrc0DLAe7D1zxbAvYfuXkKWaK4hTYnOXr8YcX4
         d1e7+/leuZRoHG+bW5RA4uK8FdxpmyvDYpGzMIG0cBX02W7yqgg4MgI4NTrgQP+zdtDk
         yMTSEY2Dx2CqV7x+KcahAg7jDDCTlOdDO5JMJlR1AvL2CNYzhcOnEF/6VbI+ZTClX0CR
         FQl4wnUILtuOwl48fjDCUCaleyv9HPoZjuDxfHVmKnLIiocomDiNYYoBzRrj/PHyS44Y
         LQUem6KfGkwe9rnrlx63o/d94ojxvXHTnpLVldfi/dNUt+KVLlT59O2XtXy6swLXKB9v
         DJ9w==
X-Forwarded-Encrypted: i=1; AL+hErHHSn1lHElC462HFPngNxVF+OVjpXYvofZDZ/CbRw+8v7vThC2ver/wdTuR4zfa3uMWW3ARkIm7xg==@kvack.org
X-Gm-Message-State: AB4q+uF6bNQgxb+rvFebPYi8W4r9Y8vF4hMYygiqylkF2RDltHOfqDSP
	r7/KwaOxy54QCv4Za9p2wSq9VmPUAeoK2dByjc23EsyTkHkTXoAqN0nX+5bF+d9Hipf7grb1n21
	WkECDsUs=
X-Gm-Gg: AZFdTZfeKHlMgKK4X9TGCYTCkqZrw5rlepcO65vv0SrcxRketPAZXgCVun9i0Q4uOZj
	CU8JCDcWtSZU/DrXp1u2a8/HUQmJkEfkpy4uQnNuw2Qj7YZdkhEzg/azplSfE7yMBHFDugAiW7H
	+f90NseHM9XzunTBJMRsW7Aqrkzi8vReBwn4kWb0Ni0bRkrHpPjavCOMyyxom/+uZO1GyNAABwe
	2PbVMpfMuLypNML3k6WiZrtWUzjK0q5SjITBoRPYY05ov+CCVJLRALO8+YeH0APspyXSKOb6MFt
	5U3XPNSRtLTpkhLpyNwBu0XjX0c7NhAcECBECeTFjUyePHCk1SHhOpQhNLEOshm0GPR0WVodUFb
	wPAcFdqoOZ16xCG++L5m/nnJ5d6Jg/UCdRKiwPeC/JMNT3gyMQ34EITLf+H8GHGugzP9ucaid6n
	HO/umd3aJ/bQMpApJlqvtZjc05unpdGmaZvfcv4cpO4RriQHYhJesLSD8vbjT2dtsL8D+k+oFA7
	jFjs1TDzgTI5qyutAYiyv5koMMbTUav9BWDZNcIH5OOl4yrsMHqOA0jFhWgCvAl+gXPPC5NAIuD
	xW0Qryu1yNgsL6p3zMhhSll/TZXJ3su0YivEh1BRrP8BB2GC1ZH0N/PnNp2gJlo5NdnoZP21btU
	R1Q8=
X-Received: by 2002:a17:907:d40e:b0:c50:5d6f:df2 with SMTP id a640c23a62f3a-c55f3c07568mr453818866b.45.1797291377015;
        Mon, 14 Dec 2026 15:36:17 -0800 (PST)
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com. [209.85.218.50])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56510c602dsm7069766b.59.2026.12.14.15.36.16
        for <linux-mm@kvack.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 15:36:16 -0800 (PST)
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c55ceef2408so25882766b.3
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:36:16 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFRNRL46ejPvpJSpygKsI6frWoHQ9SP/PbwhH371tJwJnGWOUyWIsUJUe8qOGBO3+PSgkW5i99mAA==@kvack.org
X-Received: by 2002:a17:907:c392:b0:c52:4d8d:cdd1 with SMTP id
 a640c23a62f3a-c55f3bf0a9fmr496807466b.41.1797291376379; Mon, 14 Dec 2026
 15:36:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com>
 <20261214-relikt-mahlt-entzug-3b9aa0297eaf@brauner> <CAHk-=whAPMSs+1E=q4YWuek9JNNgh-ECNT3uV_dve9BuKetqaA@mail.gmail.com>
 <20261214-privat-gepard-beunruhigen-2b625f5924da@brauner> <CAHk-=whxFoJnzA8hTBxYnJ6DAQFz65JjunYQQe1r-rCTyJQzcg@mail.gmail.com>
 <20261215-viermal-tonfolgen-wertbrief-c74089a9b28a@brauner>
In-Reply-To: <20261215-viermal-tonfolgen-wertbrief-c74089a9b28a@brauner>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Mon, 14 Dec 2026 15:36:00 -0800
X-Gmail-Original-Message-ID: <CAHk-=wiga0c0GSkx4ZEGN86BT=aE-83K9Pyy+u-==MavJuhPtQ@mail.gmail.com>
X-Gm-Features: Aa3M54qpbs1webEZzH5IISlVBtbSDN59LiXXrckdiqlWO_BGwyIhZG14B2qVPrk
Message-ID: <CAHk-=wiga0c0GSkx4ZEGN86BT=aE-83K9Pyy+u-==MavJuhPtQ@mail.gmail.com>
Subject: Re: [PATCH RFC 00/10] lockdep: don't allow page faults under marked locks
To: Christian Brauner <brauner@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	Josef Bacik <josef@toxicpanda.com>, Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, 
	Thomas Gleixner <tglx@kernel.org>, x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-mm@kvack.org, 
	linux-rt-devel@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Alexander Viro <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspam-User:
X-Rspamd-Queue-Id: CBA64160008
X-Rspamd-Server: rspam03
X-Stat-Signature: udh79uprp5dkf8r56asa6yktzf3ujpgw
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797291378-550567
X-HE-Meta: U2FsdGVkX1/x+18ehxUGqBWk0MIbFv82no1u+JeKsjlZPb2DOLsInygRlSy1tS+tN3qH/sZxWvizNeDbBaj600ZlXPVAzXfcep1hTxrEWa6sv+kaDjEfA/cJEbG3I7SRHXXOdytDO4nq13tNhwocjPpuOc0oOd0dLN7U78uv8bft0xrhCQJRW3YLrfLkzDYzb0UVEjm8dkE4D+bKNcIJuXLF0TjG85NRsLi8hGWvKTcEL7aw0qnFKkrr+lbzGE0kfWllv1Bu025qreIE+eY1vKms/Fmzgh0yxn9xyKgh+mqUQ+AeQG1bSDFyrYbPoytHQU1ShgVSs3vERkEJF9lXXNcAfqRoaOMfvmuQ4x+3O2gIHivQ5gQPDTiU5ySMxrDFWqdycWig5b8q+OTT7OTbF/IVXOpGLRJAsZC7qZ8S2/fcepukUozHvHIdxD4qZWeZepU/e6DJJ8JdkA3mNJnatDsxRZxlZVhz/v8bxeSSMMnlcYGOBrhBj1nc82voDQJfIjTiJvzI+uBys/vQ15xflg8Dt46FGLX8zT7DCnaaNdG3RZTTIsgrea2PRJWA6LP4Vtgl+uw4BVev1cvG4aUY144c1AX/7A/WibEcUxtxcZh2bhT12yY+muXjuLPY5DkeUlPPUi0P946MBxEUrhhk+1jrMvVizxsyZXcVJZ285yE+xxAt30ioH0WWiV/01njfd0SovKEr+1AvnfMhvwEDARv88mYtn1JbwEJc3/Bhtx+woJ2kuz5xtGFyb26+xZvKWqlG5fJDvKlnST4f4QCt5TPOYUt4XeW5nPDpoITLDTfifcfs3xeNbAxgFDGahERNeco0F1mFa0onbFuCGakCp9S7lqlsBXRVhFLkAhy+wny1qXX42ZdapQjWPJAyvvi4noQqTXbcVMvzhKu613/hfR+hRfmNElR8pRBbh6OI4tLbd0bF9/7IG+NFMEW0FKnK9TwdCDZvdhzej02L4qm
 y1GX3fGe
 dMP9LL3kbM0/tQDYgYNp3E6ctfalm5XKW63qRZBoSFnaq/2atNbNrKsjTK2eHAkyj4Xs1GYNudcAli4ViTJpE7FQtk8d3sXtWhK8bt9kAoyk9XmKxUcL39ZRgAiFQeMnGdVa/n345GBc2FAzpnuF4ASJnqBP80srMcJNCzhGQpPZrc0hn5xaDDjm9E9YG63gt7cTDH7BoXPZa0SingOtidpl72qtaCVv0qe10/vL60v2e/6SKZVhjaJmlg30Ar+4ABFPFcQ+homVbWNTjU80jX1Q5haHi11EPiLQlojeYtMoW6L87CefJ5Rq3W6yoFY9E/TTJcEQfPjroEKX0m8jUextpGPlUpPFZ+eGxVDQlG06Vk6aRVSH0PPTKkcTEEgl9Zl0CpkHgUyaaJJImXaYFoVocRTzCmBjcElN5G8j4ovShrdetySZq+F/XMEsbjR6JJm8WMNF3PP8YpSeHPEEx2xFit388zPjsjjrfJcg+zZ8c7zw+nLk/bT42/XV4wZpHLNq3To2H96934CU9LZf+PV4vIYVMWssyHLHTj5XAj534E0ywEOA+5m85n3G4yYMOepxnPtg4iAs/UCYUhYIcyHp8GUj/ZsJQ2YcTxP69DXxHR8aRUxxBoB/zDga0KRq4yzuBSSMqjTGFs/v4zGuh2UAG6ArcgkbUGz5pC0bIPZySlNBowwIIEkhW687L2kA+DyLVcJmPegSZIv3Ju800WlT6IvphS9o2zU/o+StK4EYcbl78T3iEy31gng==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 at 15:13, Christian Brauner <brauner@kernel.org> wrote:
>
> On Mon, Dec 14, 2026 at 03:08:56PM -0800, Linus Torvalds wrote:
> > Look what it also points out based on reading your notes:
> >
> >  - exec_update_lock: proc_ns_readlink() copies the name out with
> > readlink_copy() while holding the target's exec_update_lock. name[] is
> > already a stack buffer, so the fix is to move one line after
> > up_read(). Christian's planned lockdep marking of this lock would
>
> I already fixed that.

Yeah, the point was not that it was a bug - the point was that the
tool ended up able to flag it.

All without running any kernel, and without any lockdep hackery.

              Linus

