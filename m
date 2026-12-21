Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CF2B3606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 14:24:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=INpTdC4c
Received: by kanga.kvack.org (Postfix)
	id DC4D46B05B4; Mon, 21 Dec 2026 09:24:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D9C196B05B5; Mon, 21 Dec 2026 09:24:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C8BED6B05B6; Mon, 21 Dec 2026 09:24:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 5F8E46B05B4
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 09:24:20 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id D3E3D1213E0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 14:24:19 +0000 (UTC)
X-FDA: 85568210238.10.33A30D9
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	by imf12.hostedemail.com (Postfix) with ESMTP id DCF2140009
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 14:24:17 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=INpTdC4c;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf12.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.52 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797863058;
	b=RhG95mLriAOvL81SgR4lS8IsZXyMiZaxqnGuytV/+/jPM0k8c7EktlAfWZu4jdz3g1IaKH
	8i0DhU5AtotqLa3VzAusNHmcn1jALurCM3S01uBAgS7MrEXe0C4sk/af2ya5ZMnliNXkps
	Dk+2LnWQHgB/ZkoGo6EpAtKGIQ+vaC4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797863058;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=H0RcXNb/YK8XL+tDnG2vShH+eOfv4hr/SQeAXxIk8fg=;
	b=u7R5ls1ViBBF6SVjhOGTuauv4MYJj7KX+8qvjQMc4HYld8sVa1i4u9r4TmI/ljZWa+kt1N
	KfJMTJZnCSkiC02uUo7f6TTLqxPoBZM4WBNSYCpS5J6eP0qFOELBGP2H0VyHvjaBw3PJi8
	XZ0A80GTP83iuiBG5fiofIeMtUSHaW8=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=INpTdC4c;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf12.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.52 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so25996185e9.3
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:24:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797863056; x=1798467856; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=H0RcXNb/YK8XL+tDnG2vShH+eOfv4hr/SQeAXxIk8fg=;
        b=INpTdC4cxtP/wFZl9Ut8gs4M0tcPDEez2sTra32pv86xjaDTla/SUu6Uauj7OCO9Rq
         36KaqOe9oZJslI9RljfOdkiFCqv18m29BdFigpk3QmhdP5AdBWQyhuR8cAycvK5Nc/pn
         tXPWGp+ApDmHrtlUD+eOzOltDOUiObV8eY/eM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797863056; x=1798467856;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H0RcXNb/YK8XL+tDnG2vShH+eOfv4hr/SQeAXxIk8fg=;
        b=NafaKODseC2Dro39oqMWTbZBbd31MLFVyZb2tRTBjNarhmSuOm0cKbRhXGKJEyysEv
         gzmVsQAknW9nlBRi5zrqxdo+juZwkhH4pzKMVEgcFjCJSszpagCrzKKKGsdMyQIgS60X
         uga1YUeXVLbVk2KIcDDLf2TREBLWDJ6aZFGJwRIo4YVzyaIl+v6hnZtf9+Q+MeDzmCcQ
         E9pFVb7b+/zStJINQPieXOxU/14pKzGxsrhJJXJhoqBybnBfw1ZpqtmBsXCyASBz9d3S
         RqDRUk4fuhb1Oxga00BP0pCDGvlFl0jsrqWhKxIXpUHkposttTR5W/Eq5NyeaDGR66ZY
         mDLg==
X-Forwarded-Encrypted: i=1; AL+hErGB/rtBDWCec+X3TI7bJgmM8Pe52BPe1C9oSspJ6wnSH7IOIBwMcZdAOSsKIM5ra373TUaSANipHw==@kvack.org
X-Gm-Message-State: AB4q+uGqqUJf0vWSscrVsJ/OslzUrrTMN5oFw6L/zjTMJcOFq6vxrugr
	tBuiHWDrn2g+lvgLRqgyTRg7Bv9goQ9SEyrjhuJ1g/kXKSASUS51eevSXlVmDrjOxb0=
X-Gm-Gg: AZFdTZehfm7nbS7eDSWt7zehf/q5qBWMKfUweDF5fvcSlm48lYBdgJaLI6a2c+zaTe5
	MslgkR8oPw9MFFaxEcJ/obMSg6zMR2+lexmNqKW8JJbBugbqKSSsnep9avW9nOko6JI98Uyf5PF
	x8M55JeaK9a0Jihlc1/RlUVbPHEtVFiOMlrCo+RY1FEKTUvoVoOOyx9faNca6veEEVsX/9LWSgM
	t2bR4+XzdnEVwtE1ZrC4/QAL2Es99QM9xsIvHvSpOApeRStrrKo0NwKJt3XhLdjVvL91Wd0bZOM
	EvQ78ULDjQDLGBl3EFavSC8ufQhhb7GkXoNboMklHzAZr7VCgsDkFmgX88Y4sNwOMrYRjR4wkGV
	mICxFgfuE96H25YXj7oMIXDD0YR69PWyIkolXnUJcYBXC0RIKXT3k5G+MhuU98sSR/Dqz7g2ab3
	V2Xny82U7e88jYUA0hH5HNpoYxzORU5X9pbyfQd2s2cOvtLIpydfxtN2UIZMGfdR6u+eZuP47+6
	y7N8EpCekKbYIgIwrTs19OmEqcckRppa7TdbbfKbA3oZa3fszEs8xHhM8IEYau4SuItDdgoJ30z
	fCPfvZ1Iic6XuU/8PVhB0QTFvJ9T7h4aC4bP0QYq/L7nA5RdpuFiuwYWEwpCXQr9VqxP66xo2xf
	qoYyTx4NvOn7i+2unDuI3Jun5SAJbihB1yuJuuDKAwx2jxfvRTL5LJS/ocSnAarlZd7oBU0/9n7
	tvlI699x1GUfQu2CMQvoyH5TuYMt9/PZxuuM091WHLlD+YWjTjYgpfdlnmcWxvUpghYwS1hLCsX
	BwaNmA9
X-Received: by 2002:a05:600c:19cb:b0:4bd:8449:790b with SMTP id 5b1f17b1804b1-4bdb28a9c0emr131262345e9.5.1797863056423;
        Mon, 21 Dec 2026 06:24:16 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a00::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm219126175e9.11.2026.12.21.06.24.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:24:15 -0800 (PST)
Date: Mon, 21 Dec 2026 14:24:14 +0000
From: Chris Down <chris@chrisdown.name>
To: Mike Rapoport <rppt@kernel.org>
Cc: Mukesh Pilaniya <mpilaniy@redhat.com>, Jonathan Corbet <corbet@lwn.net>,
	Andrew Morton <akpm@linux-foundation.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	Pratyush Yadav <pratyush@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	kexec@lists.infradead.org, kernel-team@meta.com
Subject: Re: [PATCH] mm/memtest: don't overwrite KHO preserved memory
Message-ID: <ayk2jt7v0xBNMyJ5@chrisdown.name>
References: <c703bd46244910a2af6dda58277c4bb101204103.1796785170.git.chris@chrisdown.name>
 <17071821-3202-4010-9e69-11786b35192e@redhat.com>
 <axmSHD658nhKrC8r@chrisdown.name>
 <6ec93cc3-c6a0-42b1-9e01-23526ee7e13a@redhat.com>
 <axxK87BxpolmhEgv@chrisdown.name>
 <ayPnKKOKxFps9886@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayPnKKOKxFps9886@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Rspamd-Queue-Id: DCF2140009
X-Stat-Signature: 8ngzcs94ijuqbncakh9xbtwtophxg4ka
X-Rspam-User:
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797863057-644517
X-HE-Meta: U2FsdGVkX1/BL89HtvyqeF63/nZla3nQVGdqJS9X9MmdAuyCR0RDfQyMe0kKpXuj4fR28rEYJsztU6TXZJh34OsdVAHu3OLb91IyYwkzk9VFpoAGSbPSv74hyEQucF2yyjQLyOpdRLzhq9fx2Syf+Tj1Mi8yaX3YgQ7CTyzIatQClViwv86/rvvLF5gkOwNSHDa1XTlpjlBgMVc19YmftOgf+HZnmEf0yS8gtrl6hfBaEvaslcTjSqq7PM+Xy03XKDkE+ID1+NfnDiBKAe4A+zz1G5dgzHgKrovbrLe48wm+zPh+G0j276EagHu3G66L1LVYw+i0g3vF0oWU2XnEymZh8kbW7RHrgkG3os48Il7pCwVYdlJEsAdL3X+0DjqmyU4Iw5P7+ogQ84lc1iN/Hiyj+hpFSYRcmLMDIIfbmW/FvzJI8g4CZZ0eUmJAkEfdfExHckoVIOS3B3ie/NoyXE4PZiNewUeOHaB6wS7Z/gNlEGQkXdZRXAFVPqOL6IjazhN+PA1BzMlzn03TkvPxbDNzGvz67MNnfefepdl5XkOGkIItVRAiQW0eeKUVNF26YG73uuY+396xB33Gxs9oeWsOebNaJPpdb5EFh5t4cuKFdjWICfeHsFHLOWJBGGYhUiYDxPyQyrmyJzVom4eXKeXG58bQGhIyOafhwwhA3qZUeE+9JAbfDvuIjscotrVJGPSyjt22xBlC5p9M4poaCmfgM9UEbGBRnieYgLNoREPAj6GaN/frscTYfg1kiTNUvq1xQUdmcF6CyYr4HDsu+RU1X5rbbwsYpNmwyJ7wQe+Cc/vcvD934366PU1Y1qhH/tI+O+3p1BDQChew01MAWd51bEL09hWZBk9I2gfVB7CQJeTaLhzYy9PoDJy8lKoMBzmex3hiB7i9h02VO++T5nIJBQ8Rd2iq02DZ1vdS0SIQWJtq5VKGxlR8poDjPkz6Bv//9/fGDPPJVinZLHv
 gP6mb9UI
 kIS8abcmZxbWQ7HUeq+tnjcWllfLWTD2sPlMyKt1UDZWpKfqwO0oZ6El4TTDwwOwXu+WQm3LK59DBxhWB/EFUU2H62c5KF2G5bLnmmEKCR8oIYZ0JznMUeZuJacPRxV72zyCWV7K6uG2wJsh5P2lC1fswgvWO/2cNs1do8197ZZEyuc7UAr8cfxHjuWANIESSdx6bJF35vBKIBgc7dVCGTFObPF226RHZS+zHj6kXw+md1lEPKMD5QdFfWQFaWy2wq1pVt/EjmfzNQ4dsACFg9OGbh9azsrI4npAor2BBafpedmZOPLmVDdK/4nVlFNinPOWkTo3xPjqh6W9ZT7Jncs+QYxoNO4pmfCCuQHPtU6NbK6kE2jHJ5bpRtkih8lxBtWpKjR6cUWcpUHjx8RoaebPzL04+5N4Xg3B8DvkVNbgJ2wINxinXr/9jY1LxPIrsfSKn9h8Os8ifrEBAhIP1fKwV79cohlxiPW8zXzediyZTtQtcjz8piRxz0hPpDaua0Nyq8uBb/O5fI39HMneT0CypuF5Mm1md90dkVYpaIqDg+VHm6IxPdEOQBQYeJ9F/6Yhjvkt2oWIwRI5CPwQvQbUEvQBxGikxciKH5m1ILw78fEneRGmNSiYKNzahidvOEpnZ1Csr3ori47amERhOjMPYMsrQvi+vPUWGdWPRaBNtXLCaB/Q0ZedJv+RTo5UwSmjI
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mike,

Mike Rapoport writes:
>I don't think it makes sense to memtest KHO bootmem, but OTOH a KHO
>condition in early_memtest goes against David's preferences.

Yeah, that's fair on both counts. I'll drop this patch then, and we can
work out what memtest= should do after a KHO kexec when we get to the
iterator.

>I like the idea to have a free memory iterator that walks the same regions
>as memblock uses for allocation, but I wasn't happy with the proposed
>implementation [1].
>
>Let's revisit it next year :)

Sounds good to me :-)

Thanks!

Chris

