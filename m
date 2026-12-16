Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DCBE8606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 07:01:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bd7e20Zb
Received: by kanga.kvack.org (Postfix)
	id 072726B05B1; Wed, 16 Dec 2026 02:01:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 023016B05B2; Wed, 16 Dec 2026 02:01:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E54306B05B3; Wed, 16 Dec 2026 02:01:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id BCA466B05B1
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 02:01:27 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id BCA3EA0531
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 07:01:21 +0000 (UTC)
X-FDA: 85548949962.09.482E7CE
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	by imf06.hostedemail.com (Postfix) with ESMTP id C8AF5180009
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 07:01:19 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Bd7e20Zb;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf06.hostedemail.com: domain of jinjooo0321@gmail.com designates 209.85.128.182 as permitted sender) smtp.mailfrom=jinjooo0321@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797404479;
	b=A9Vv0SMIHN7n/ZZj6Hvp5s12L7pNojm7UykB0vT11Om+kio/kb+j4wWDdPq6crw6XuIgXt
	z0lHtrqCiigXOsVSKR/4ZzMn+jguui6E0fwAm76NitePsb5h6RqNL8TETvJdmDJ3uwbXuz
	bKZXnZ894vHCWC69l56FhLbff3hNCRg=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797404479;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=M7tkCuSPpaJcx0r3dKTM3dIIGc9fRGJqX2eZFGtWHtc=;
	b=DkbNR+bUMQelC8d5LbjWVm6SwTlEXt0KiCx/o/UqqaOKd7nwS6vyJk9LFexXfx0beIJOc6
	buvXTHbp6pgoPBzmZ+shxkQGfi5d9s5UgQzLohIoIJZ7ZebyXfFdMsdoI6pao/KuSEgFgN
	57Ur45pGqDTEzCFZsiiV/LIcnXJQWQM=
ARC-Authentication-Results: i=2;
	imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Bd7e20Zb;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf06.hostedemail.com: domain of jinjooo0321@gmail.com designates 209.85.128.182 as permitted sender) smtp.mailfrom=jinjooo0321@gmail.com
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b5e346b658so19065707b3.3
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 23:01:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797404479; cv=none;
        d=google.com; s=arc-20260327;
        b=dwf0JyY1ryufJ8bg7MRgynQubNOztnXCtYR54O1CumhggDTJQS2f/+bTq/6K+46e3H
         +MvGHwIttZ7aiM0GoS75RyCpJoE7TMPkAFVcPlsw/gzmSU7vY9D+pdh4hQTM2+bEQBsi
         jAL3Ew/++5Um3w+4zVUmTgNFqiRdzJptmKZDRNr8N5v46whmNOJdA02ZLRLo6/HmxneC
         Aoasw4cOyPs2fJ7u1Ce8A6sJTWhJP7SzOJ5131m4+/iZ1YdJ5sQQyTe3RU1tVSZNLQ4B
         BlstaxyaSVFiXMIiCq6RV3TFswHTAfmC4xlfw4lg5/nwQbwe9Bpyb+7w6bNugnTHuoqS
         P2+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=M7tkCuSPpaJcx0r3dKTM3dIIGc9fRGJqX2eZFGtWHtc=;
        fh=9lflLYK9kbogBQIPBaqRtwVfJjWlP6J2JBEyBsWKFew=;
        b=HFyoaH/n3ZmhM/ZoLrH3pyrXo74OghkiY79ySkxSNFOLbr0xwuA0ZcrGmjpravhQ7u
         oxDjLTnCl16+P53oSGF+ab5rEDvvra6uEKIIp5Cv2sZrp0nn4cV/7makPKq5sIyMFq8W
         34+B3Gj7MOhRCm/QKuKxmmqhznFQAM2/HbuuLQHIYjTlX1E9soeJM0BZkyH9dOia223D
         dlbnTz724vnFnmDU9VkziYKIijZtOh9KYCHmYU9sTuNF6FbH5xhSTMQpGc4Te2/he3sw
         7tKEhdpz8rt5xPzD8XE2i7ZIiugkP5riMUrG1bpOf+ZjfjHdQz+WhfBZS87mjpVw3Zt2
         VJJg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797404479; x=1798009279; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M7tkCuSPpaJcx0r3dKTM3dIIGc9fRGJqX2eZFGtWHtc=;
        b=Bd7e20ZbfII0ED/1aJF2wRriij8Qu/hjVX6pyQjIWaVI7y5oE3UtGjHG+dcL+fd4pV
         oXLyy29sOYyYrxHQI/6pq+1j1I9a7+THDw8+61TBcvl1YjsG5NFm7Cd0NQ5NFifTd7wI
         OjWYNP8J9C9ASlAlXmXIDsgXUOHMEWlzH7OGRu43fhx6TF90JWX/370BfIqDunZHvwUn
         L7bMu3WcCBGBSZ5v1EtFqLRz/6Ah0eLh7W8/PtCYKYmiAWBwTIokzsHeKtPK2I40+eWB
         h4+rvu2ggQ9b+H6tVCVGfVaFLmfgNMcwUfxrv0jn+0Ocwyua8zbsWHOo+Qc3xPDN1tyk
         LJBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797404479; x=1798009279;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=M7tkCuSPpaJcx0r3dKTM3dIIGc9fRGJqX2eZFGtWHtc=;
        b=WvTNNBCY0XrFlYnbOcyp8eL+HhimzRJq0ZRNC/7/OldEP8W4ciKRJQWvEbol00akrb
         C4ZozWx4B8Swp8FnOcteWzeXmLg0A8OOkDynBV9bOYsBc6RSJA0r2jHiPRV/d5S+m8S+
         mE1Hk1SgmguHtWKv2ko93Xhud/rwRaNUr3eJE4gW84eXPZlE1JCSYayi+gbviuDrcBhb
         l8vHFnRNQkn7NfLeUxQ55bFM5uerZYow7ueuzOtD3qlcBIJETNCnNhZxqad6ZKW0qqfz
         KFPFxBVU1XqI8qpxZxj327ujscj0d2KdKbJpTNXhbCCpyZaP+9ttWgztl5v43r3qKO0a
         PuNA==
X-Forwarded-Encrypted: i=1; AL+hErGJhKzLt7zuD7Cv7LmcFyGLQIhujQ11Ku6SHZ3ZccAOazJvlO9GTJl2x7Zq7js+tyjM4REv9BKJog==@kvack.org
X-Gm-Message-State: AB4q+uF9Ru85Mn4lGTenI2V5B0xHaaFASzTHBaQMPmLT8hOtNO2SJZLu
	oAkL5D5BjH78VgFK4HzqV7TsywduqJDLK7h/FEjEJjunBL7mFKeUGWntmcVKMfFcaeybglVxGxr
	/6BKLENdpEaKrkpksjjyd5tMeimK+nlQ=
X-Gm-Gg: AZFdTZfBTBIl+miDbq5sBCPKb3KqxQ+koyzLoS/V+RO5bNvp6vpTwm9j74QeNVwygLB
	PfPU19wqeSllyIDCBA1DVwYgmNz1oejLuEINRyBdA8Vizc/3a7UfzGB1x349bYlx7YQeV+Ft3a8
	XAljnqyguestXfQKGk0jo8ec08FeKIwS35EDe4sKW8ONEg9wBoXubtTaLxfXQ/T1tFb26NyefrP
	v0qQvstWa2qWb6kj4dZAS+Qg98EV28YdeX0k6uWzW0otVQA8H5FIcDWmzdQtdI8htrMcvApe4mp
	KRcq0vKXgvwbgFesbFi1Hl3K/TAVPxEOCavnckrWedb6AyFKVvgVdacbo+iDlrMdiD/D/iTO4xF
	nyd7BIk1q0A9UtiTi2bVxE+SZ6oryfvq56SbdXuoRprqItQhOkE1O1D4=
X-Received: by 2002:a53:d016:0:b0:677:d023:49e3 with SMTP id
 956f58d0204a3-680a44ab6e1mr592279d50.65.1797404478739; Tue, 15 Dec 2026
 23:01:18 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <9huzfqwent4i.fsf@tarunix.c.googlers.com> <66478b7e-d265-4842-b20e-76985341fb56@kernel.org>
In-Reply-To: <66478b7e-d265-4842-b20e-76985341fb56@kernel.org>
From: Jin Jo <jinjooo0321@gmail.com>
Date: Wed, 16 Dec 2026 16:01:06 +0900
X-Gm-Features: Aa3M54p72rackUrJA2ms5pSB90KEEftgUNCK89t8nG2UmqPuu9COKCC6b-bsAr8
Message-ID: <CAJBmuSizR_UREyFTY-rcRpA0D2Wj7LaCXZTJD3hmdcCJkGjP3Q@mail.gmail.com>
Subject: Re: [RFC] OOM on unmovable kernel allocations with large free CMA (no
 non-CMA -> CMA migration)
To: david@kernel.org
Cc: tarunsahu@google.com, linux-mm@kvack.org, 
	Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, 
	Pratyush Yadav <pratyush@kernel.org>, dmatlack@google.com, 
	Chris Down <chris@chrisdown.name>, linux-kernel@vger.kernel.org, 
	Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Suren Baghdasaryan <surenb@google.com>, Brendan Jackman <brendan.jackman@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, David Rientjes <rientjes@google.com>, 
	Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, Kairui Song <kasong@tencent.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Wei Xu <weixugc@google.com>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, kexec@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Queue-Id: C8AF5180009
X-Stat-Signature: fewist76xrzgjb3ma99aj77dmrsdjefp
X-Rspam-User:
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797404479-777766
X-HE-Meta: U2FsdGVkX1/Wq31SKtXPUpUuA8lJvL+Y/N3fcPE4jMeOs4jOwcBVsbNicYQOsPvaYsGp1R1XltjBZV26j7bKevWPplL4ZDkgllYPJcIQviuI6ThjV3H698+21gOAPo8Fd1b/U9V+Yr9a7XKRb+GPTp4y+Xd82jJ9d16TcEE2yCmu9UuYMb0RseiTYbTOzm70lbS8HstvMXVoVduF9/2pO7lIJgW7QAZjItu4wER/dAWDjDubOFAmrAmlJw3h4vmClFkd/iP7TAJbyILiPZDAGcgFTveyoRNwvUwtjIReagH2EA+inh38WTgbL+b2UFSFm3rhdJKUm9bWAbfZaYj9/gX6qcKWz1AcPxMCvc/MB4EPFL5mHdToYBF/CDo3qB+uN9GbC1j88fnSJNC0KhP2bpC86zHGqxfyT/ntU6qV9n6BRyXf4gfh9eK8KwZScxrBlrMUh8c2uAas592FUWtwyTbO5lBJtpquE1j2ZJHXU8o+7HyhRWRjislcq2FWvd/iHpkePx2WL9SHdvhGagkF7gmJGj1oS/VTBbyPNZ7CGEP1UltLvLUMqoagpBw4YvMYZ6a/TAaNpNEhW22UDpLg+iSGyhFPg9Cd+bUBh9eTUiPEDeetMALOFZpfs2VLbMdKzGz2S4yROihLla0+sdvkk2lCeJgLDH/ds1YVDIZPkGtM9v30Wc8fzaqIg+eUp+LXqapn4Be7wh6UZnjW3fnW1fbSex47kyUFVT2re6XvCKvlggVSa6BAT5f22A1c0XAgoFEf2Y6Fo181StJN0Z3rLjZYQHDHxoa75aePiiNC4OTASv0tx64zr7b0L8V3Rw7LopKUwgqDFhwzLInFZ0sYLPj3X9bjpoo7dao/Dq6LJlVN8MnJmiQZd3jo2FMpuac7J82br4BR81fAJXwt3vY4GPJow6w83SaACxps0R5OdoEoRx75mRTc41e+Vuq3PGMTmAiPjQkoAMVv4ts5oLs
 G2KQpD0C
 98FU8edHGPyWNjt8LBamb1NiXEwGK7fkEipnxSKP9cHElh78miOKet9fh45TAIhn/aZrMjM2lk3Gv4/aRoz6m45hVTXJGiAAJNZi4TITsI95ar9U3ccTr9kR5rwRImOSbuVVVXANqtViV5Lb028YjcLiV997qmh68Na5pmvVagtVvbMYwfjTmr4l4z8LV2yxd1gwtudXftf2lAHQQxIChEbFFp2RykmJQvm9UptCEblKxFktZOa6H7RO8wXCXoFLbXSEA8KK7pwDMS0tDPaSM3HRZ+XJNXu+ayMYggkUO0cTu2M2ZgX/wvxOrcazB1UENUlcbPI7fg6kHPzgR7gPcg6VgrTA9lbubzZIu39oHN48HuQOi7x7W2oVDBLmkLRd1OpDwObROB2hJ5PDy4vx7ks49l3DoNCUCGNyN0DBPy6lt+OXVXKzhuSkmXL3409x16v9QgN0wVysvPthzOynebN9mwK9/KhT4v8WKKjso3cruo8jSsDPosibA9suXxIsGw2HkfHgt3W1Gmdsb2524FujnpTJP+c/YE9gJqdwzG9MVxG9cDfVrC11Qc2OvtMFFrnWDEjefrak2Dim7jM87a9l4nsDUZtxEQzNTzVRah2IpomofGvcicqIJtuMuZfE2494UbnHQAd5VebZlzWjTPd0mtUeRt5Y+ea54lOaaT1su4NXRfGS/KnaMKAO/k3hSjuWt
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi David,


> BTW, is that also a problem with ZONE_MOVABLE or are we already migrating
> movable memory from ZONE_NORMAL etc to ZONE_MOVABLE when we are tight on
> unmovable memory?
>
> Or is this really only a CMA problem?

This does not appear to be specific to CMA.

A similar issue was reproduced on an unmodified v7.4-rc7
kernel with CMA disabled (x86-64 QEMU, 3 GiB RAM, one NUMA
node, movablecore=1G, no swap and THP disabled).

After anonymous allocations fell back to ZONE_NORMAL, the
initial allocations in ZONE_MOVABLE were released. Memory
pressure was then induced through page table allocations.

All three runs hit OOM during an order-0 page table allocation.
The last complete samples before OOM showed:

 - ZONE_NORMAL free:               2-3 MiB
 - ZONE_MOVABLE free:          953-966 MiB
 - Tracked anon in ZONE_NORMAL:  ~500 MiB

No migration of the tracked anonymous pages to ZONE_MOVABLE
was observed via /proc/self/pagemap.

Georgi recently proposed an RFC [1] addressing a similar zone
imbalance after memory hotplug. The above reproduces a similar
imbalance without memory hotplug.

[1] https://lore.kernel.org/linux-mm/20261215113757.1239042-1-georgi.djakov@oss.qualcomm.com/

Thanks,
Jin Jo



On Mon, 07 Dec 2026 10:36:42 +0100, "David Hildenbrand (Arm)"
<david@kernel.org> wrote:
> On 12/3/26 18:58, tarunsahu@google.com wrote:
> >
> > Hi all,
>
> Hi,
>
> >
> > I would like to start a discussion on whether migration of movable
> > memory to CMA area support is useful for others or not.
>
> BTW, is that also a problem with ZONE_MOVABLE or are we already migrating
> movable memory from ZONE_NORMAL etc to ZONE_MOVABLE when we are tight on
> unmovable memory?
>
> Or is this really only a CMA problem?
>
> --
> Cheers,
>
> David

