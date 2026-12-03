Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 73F65606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 10:17:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vM/f3Evr
Received: by kanga.kvack.org (Postfix)
	id 90A0C6B05BF; Thu,  3 Dec 2026 05:17:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8936A6B05C0; Thu,  3 Dec 2026 05:17:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 782D76B05C1; Thu,  3 Dec 2026 05:17:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4F2B56B05BF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 05:17:02 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id D0F79805EA
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:17:01 +0000 (UTC)
X-FDA: 85502268642.19.E102722
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	by imf23.hostedemail.com (Postfix) with ESMTP id B9E40140006
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:16:59 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="vM/f3Evr";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf23.hostedemail.com: domain of amir73il@gmail.com designates 209.85.208.43 as permitted sender) smtp.mailfrom=amir73il@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796293019;
	b=JPrmT6bb8AXsgzST+A60e0cgDFEOuBAmMCdNhN3n0Aj0zFGyne+kOUj1DD2YeFBenniylQ
	47Qo1wspC7nKBo7avOPm1Owf4rbFAeYfYHGVhHJ0TfjrBYZ0GJgi0ms6fxVANBOhUBQmVN
	tYubJPqqfimcUv5Y17D+lo0phOf24Gs=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796293019;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pT86BNdm0YNwmnBHWAEZehGK5AcR+0+J87lW7o900Os=;
	b=JvAGSylH6uevBhsd82y/oVyR3x+ZthjVqSP1c+6h70FoP9x4h7tqy3tpgarpr2SejneLCZ
	kcLKBXFpqe+fHSOGzCminsxAxQlL7fY0hP1PAfL0JZNY1g4zLmrqJS/iG4VTWarUvupAn8
	zoI6XWVE7J/Gjyr+zpkM+6KfDHye1Sg=
ARC-Authentication-Results: i=2;
	imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="vM/f3Evr";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf23.hostedemail.com: domain of amir73il@gmail.com designates 209.85.208.43 as permitted sender) smtp.mailfrom=amir73il@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so16259976a12.3
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 02:16:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796293018; cv=none;
        d=google.com; s=arc-20260327;
        b=d88dWE0V/IGzWjN0Nnw81Hbyc89+YU32fCUznNIVuCUD+h+pOSM5333iCFyoXAcYmY
         gqsjGDIZd2EKZ8HrCgfpHV/K0cdI6jGtrlGs/FAUJL6zixpy6O8DN+rluUwhUH6SM8Bj
         F7vVGwbGVvh4Z5xhIhX+ppa3XdPSCqnpnmSpVXFKWTlrB3qaS28vIAsibdhkd5pchcSU
         oytze/RxM/JbaIDL+GIh69vByTQ/sN8iNL9nQiJD6E+qDuTpdaY7lgNNM5xZ3cK/EBHj
         DsB9BqI/Bl6cjw8vRGi5B7mhp1WY4RWGQXY2yEIZ6mkA/89hu3X4OQU5pWmzT2V0lpwg
         1dRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=pT86BNdm0YNwmnBHWAEZehGK5AcR+0+J87lW7o900Os=;
        fh=Aqn/bli2Uanb1TDX2Vi0SCd4J2pIETYj3VYP+xBPjwM=;
        b=L/QkQcEDaUwNxNLp1o0q/A4/Q3WZUIn7SW6AJAWmUWnGR/fbTbYDMvXxQM22aRahrE
         5/xY/OxBdPdrNs3Wk44lcATE+5eJ7EP4h1/XM05e8Fx4U4fF2rrJG71k2Hv7T1+FK7zg
         jBFMe6jMy83El3tLqmfLxcjKqUmpmTCWE4AwAT5TALZo3OiUEQ+OrhtCOJBuGIXoVkr4
         PXMP62moTbVnvghOwwaOSGwjMAOwstFPZ7hFKlhgHv3yMVvUUMk5mrZagTdcHfZET2Bd
         FuxbvcUbPqVGopRv1l1P3L8Zize/G40z9LniFPKo1EdGj6qZ+5FHquSwEZmCWHtVU3Ev
         lCUA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796293018; x=1796897818; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pT86BNdm0YNwmnBHWAEZehGK5AcR+0+J87lW7o900Os=;
        b=vM/f3EvrF1bttBLBLB4gqZh/s298UfhVmk+NjdWNujqiovnLKZ5wlD3UkzfhRclDAR
         sIZBXCxcliyRbIvWNXpr4CRWEopOBgQFClJZItucQQeVON+RTdc31nslfuJU+AfnVNqR
         AG8+7OdAPS1bc2e84Cc/rHqSyD1cNOQOKHjaFI4uUDyZjwSYKRN5HlC9k8tgLORX9Lnm
         wwILD92wJrV6T5CldVyyXibsGWN8TB4kQZGApHnphIDrzybrYpu/nBzTNAU6NXzH2WFk
         w8QiZXks+EpRFvugm9sOD9E3L2theEYgnrIAidkjfqGGLlSS0zqp9SJlkI3eVn38uFR+
         AsOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293018; x=1796897818;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pT86BNdm0YNwmnBHWAEZehGK5AcR+0+J87lW7o900Os=;
        b=a7V9OI7qpTykH4OKdy0c6WTxd3PT9+7KaLH81IUSs9srkLMCs+wLsCdS3cJ90IEPEI
         Lk6cPv5RW0FHO/FnuE8sQ+tG4eWfEp4kQWMEieCUNsZt/cuh8PtYIsVoIPVfvOscniqq
         kIcecGOzVZNHCoqVbJdop+gLdFt+hvd9rM3Sy3oh3UyXfjnO4JX3p8ftaTHl3eY8oqAA
         qrMwuipb5/r+f04F2TUYuJ5KgvXHs5QauH1oymp71yWybhkaAJUgjksjzSmOnn0qLSEK
         plQYJVOqJvaPqXv/DrSaqHkk3Ajk3qX7IsxOv53AyeQHsFjzGgrs+QBW6nroTR9WC62V
         d8NA==
X-Forwarded-Encrypted: i=1; AL+hErGFrfMAoTMU/YFBP7u1nDhdgfxl+Cpjd3sh9XYl7ZWyGQyNfPh7bSyGqUr2fWbwCZvT00TZPu6I0Q==@kvack.org
X-Gm-Message-State: APuU4Z+tR21pUg1sNv3MMEbF59LiPWZUS5QUq3TP5mfEcMkP9oJ8IWE4
	JZlG1UjaBsmEbQBYBbDA5SIjG8+7NeDEw1btDbC97bQj2FKzgA3YihgIEtAVXaxNYCiTuSxpXyG
	X6nK0elBnH0b/LSFEV9241l3G61i39us=
X-Gm-Gg: AZFdTZfvlwAmxdJzGE82Nfl5Yzz5wGg2QbLh7f7eZEnOEle6J2nOFcKb3TfvNOV22nQ
	zhnBhVL+50uagUnzDmFVIVCaGzN5HkkXNAnHZVN0bHsMjQTSZckwpRMLLAOyLzZ+ywx3CG0u8Zj
	dmKr/qUo/1oOKBN+6dN7ktDu300yxIDPbKDqnnXWvK7hxJlwECSXgCizmFIltgDEYem9yeEgxsz
	znAGY/rmZldWx8si/v7UFY1oe97M0uRDK9xOqZkXvgkKbo3HIvB8R40Xhrx51mSHo+grFaEhyR5
	4ov2Pk0ZRjBMpEezMzkTZIu3XaJLTb9jtOrJwyr2dgZ+Kmg2YH5Dk+dZIBUaqk3pFpXwzbYOG5U
	ePPkkbbCPPKxei59i1pwKFJUozfkMK86TGJS+vh5kzbkEbe5tw5Q2y9TmHmyALq/huaGuSw==
X-Received: by 2002:a05:6402:42c8:b0:6ba:c8d4:1cad with SMTP id
 4fb4d7f45d1cf-6bac8d41d4fmr23764566a12.15.1796293018090; Thu, 03 Dec 2026
 02:16:58 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203020416.3569911-1-dmnk@google.com> <e983d54f-bb4e-44ad-8aff-eb2c350082a6@kernel.org>
 <axEy7hfKP7glNo9X@gremlin>
In-Reply-To: <axEy7hfKP7glNo9X@gremlin>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 3 Dec 2026 11:16:45 +0100
X-Gm-Features: Aa3M54pPzmZtDly33E3lLBQ4KzKRGEwEaY_ZdApWEy-xodIpAVj0YRVOlH1F3Uk
Message-ID: <CAOQ4uxgYLa1=HB2kM9L_6eMNARrqp53eRZ4=m+kJdgYbw3ObKQ@mail.gmail.com>
Subject: Re: [PATCH] backing-file: enforce write seals and writable mapping in mmap
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>
Cc: Dominik Maier <dmnk@google.com>, "David Hildenbrand (Arm)" <david@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, "Liam R . Howlett" <liam@infradead.org>, 
	linux-fsdevel@vger.kernel.org, linux-unionfs@vger.kernel.org, 
	linux-mm@kvack.org, dmnk+artist@google.com
Content-Type: multipart/mixed; boundary="00000000000041c8800661b80fee"
X-Stat-Signature: 5n68fisf89ac663m847gkgh53eghxe7u
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: B9E40140006
X-Rspam-User:
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796293019-800120
X-HE-Meta: U2FsdGVkX199s6ZZPN0QHtoEmvGnR6LNpZwWQVRC3aN7DkfpjnfcQnbKCON3CIfeqNcJVtU6mxY8VCYQoqzovD6ExMHqvnoDV3SPkf1VO9LIpJ93LaJnkk4YHH6Plhg4T/tTFaFzbleB7WWwwUn5ZfxQCDSlpbJ7nFbgz/3WHPZn8DYTllwlpOEJAtsZ1h5utHgiOUGpDp+6jV00XutynwZI2HCV0+r+5m6Bu+ZaCPsToMfWKJqxfKfSotF2a2GWxjLHdomIn1O8W0dLKaaajV1ezYXpx9VhSCjnbiyPtXsBxg7b3oF8YW7ZTJcIiL4iaVn2Tjx41euqylVQ65HKZNW6A/71t7eLkhwytpCWN2k9z302beGzlIuqSyJ0MrJfRjxzxjDpcJsmUGKd4DraI3m1kvVxoMQTw8vkJutcDLFO+UnYwpE4Dh74VzSvcwvp90KrwY9pi3w5UCpgvBJNLSFQKbEKhwNM2R693w4xKSzyHWZIcuWLbG0vfqiW1VNo3NOetMV6lAI+s0e2GrMpNs4jvXh2nOGf3aVMnrme6JV3+6/9rlrlg2akYoYaXj8kt0tOBgGn7BkJS83lZjxlQL8HH8xl5C2gBcCIQro/0Z2sTbVhCEHRkzgJI6HKg2+DrMdUSlZCtA9civcp4QtbcpTybbo3nKj9R6lmohhX7D6gZ61VUE1FLWou8U17fe4db4bCthzff2HN2OTzG9p7AaHxVYqiW+Ay+KpZQiiBCW4bvUTZ57o1VWaMnQ6BEt+QtLyRfu+MHZahi3MuLdbHUlO6wwYAsPXFuDkrihz4D5vAE6pGSGrJ81IrnBmndlS9YqS2U60wBQ/kekitFE7i2MII9WKXFSPr9T0b+NPZcPxTxpT7ylo7EW8oiBmmF+BBpSb3jLiL0v6O+mJdwhKenAL4uwXkhBhEp12hPFoD6xSKIut0eenQb6voqo7qGwOQlUdCoy7dQhW6bNCQiy1
 Z3Vl+u3O
 a7H9gq4/UOB0vJrPzJh2Q/O/nhBhrRZe3tIBqXy2cdR7fl7V7RTiq+yJAwCRsbdylU3XMHzgnOzqGfd7Macsc88AOqVno7WFLAA8RtAL8RYtDYcGL5+YG4WP1PjuxRuXGqebyHm6hwHo00hQsORiW1t30BGAApC1DHfgBtLtDzRpBzWjTixHeNlCjRGKdyF3BKWRMgzKeZ3ROAKRBszXZeUmpsJZGBOQ1hiuLjH/D+0r5lyVRnfdxVgciXlurCY8AoBcKmpnPrErS3Lhw7hxIv5XWmdczdNf4xHE5XJEDMl0me4fQ0T+fku2X4q98RnAlfE9wAwYXDbD0ek4WRkJflZI1cqe2gxr9pjajGVw2VwsYHsSUs4vWlx9PqnLgwGsUIE0eQs/8P80jWQauYdRExI33VRpuzkwlFulQPJc+dW6qzmIa1drTOx0/HRKOHDM40MXos88KRl+MI2eLC1Ohvd110p3h4XYsvH521WzMO2MoO0GMFYmQHbUIk2LZrgxZB1vj2TXJpr/yEU9Vkz/Ox+AT/og8kKqq10u+vyysSq6eIONKbl7a2Vk7RR67VXhCRoHhhXZw1a6T4BmV2oJWmNQ2mPHwkC76WLpaLAujuo7Lp+jYWBX/KiNYh18Ke7nRceu5XB4HdDFMRr7pbEWTUFOmjRXjRyTb9hh+orAXAG2f6lRbC5qOgHMHeP2Kimu3AuaqUo1KsSWSEter6/nFlE44rrAtT3sI7RKYrz6s0hejCqXAntSKBacnWI5fRPuLrkIL7NYSChPi4mtUTaVjp1D/W9JlAGWrD8m5zNjmyf1I1j6qtXIkhpvbE8jzoVFEAG2Aq0XXEwaSqKNGam8naPAyH8SYiqFsvjpyzFJHLqq7QTk3d5eZpimyfWrJ8JEfgTi84SpqCKB1+v0yzBQC9TPOzGKDceuqfXQdAV5xv9Y8qzujI0mFdDss4OL4Z+hO0H0+aQq6XbRjnTdUHKaV4aWuTcLS
 hbO+V7Yn
 d2ua6u5RaxUmCz8+D4Xir2maEf5G9w3L
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--00000000000041c8800661b80fee
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 10:16=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.o=
rg> wrote:
>
> On Thu, Dec 03, 2026 at 09:33:34AM +0100, David Hildenbrand (Arm) wrote:
> > On 12/3/26 03:04, Dominik Maier wrote:
> > > do_mmap() and mmap_region() check memfd write seals, FMODE_WRITE, and
> > > mapping_map_writable() on the outer file before calling ->mmap(). Whe=
n
> > > backing_file_mmap() switches vma->vm_file onto a backing file,
> >
> > Ehm, what?
> >
> > Lorenzo am I daydreaming or is that completely shaky?
>
> Yeah sorry Dominik, this is making changes to core incorrectly, mixing an=
d
> matching a bunch of things.
>
> The problem does seem genuine and local claude confirms that, but it need=
s a
> significant rework.
>
> Given workload the simplest thing is for me to take this over and address=
 all

Lorenzo,

Do feel free to address anything you feel like in mm, but fwiw,
I believe the simplest thing is to not allow this from the start.
Dominic, please verify the attached patch.

Note that Christian has already queued a similar patch for banning
pseudo fs passthrough files [1].

Miklos, do you concur?

Thanks,
Amir.

P.S. I intentionally placed the gate outside the S_IFMT switch
to future-proof non-regular passthrough file types.

[1] https://lore.kernel.org/linux-fsdevel/20261110-work-loop-pseudo-v1-38-4=
c998976c6c7@kernel.org/

--00000000000041c8800661b80fee
Content-Type: text/x-patch; charset="US-ASCII"; 
	name="0001-fuse-refuse-kernel-internal-files-as-passthrough-backing.patch"
Content-Disposition: attachment; 
	filename="0001-fuse-refuse-kernel-internal-files-as-passthrough-backing.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_mx7dvrnc0>
X-Attachment-Id: f_mx7dvrnc0

RnJvbTogQW1pciBHb2xkc3RlaW4gPGFtaXI3M2lsQGdtYWlsLmNvbT4KU3ViamVjdDogW1BBVENI
XSBmdXNlOiByZWZ1c2Uga2VybmVsLWludGVybmFsIGZpbGVzIGFzIHBhc3N0aHJvdWdoIGJhY2tp
bmcgZmlsZXMKClRoZSBmdXNlIHNlcnZlciBjYW4gcmVnaXN0ZXIgYSByZWd1bGFyIGZpbGUgb24g
YSBmaWxlc3lzdGVtIHRoYXQgb25seSB0aGUKa2VybmVsIG1vdW50cywgc3VjaCBhcyBhIG1lbWZk
LCBhcyBhIGJhY2tpbmcgZmlsZS4gU3VjaCBmaWxlcyB3ZXJlIG5ldmVyCm1lYW50IHRvIGJlIHBh
c3N0aHJvdWdoIGJhY2tpbmcgZmlsZXMsIGFuZCBzb21lIGNvbWUgd2l0aCBzZW1hbnRpY3Mgb2YK
dGhlaXIgb3duLCBzdWNoIGFzIG1lbWZkIHNlYWxzLCB3aGljaCBwYXNzdGhyb3VnaCBkb2VzIG5v
dCByZXNwZWN0LgoKUmVmdXNlIGZpbGVzIG9uIGZpbGVzeXN0ZW1zIG1vdW50ZWQgd2l0aCBTQl9L
RVJOTU9VTlQsIGFzIGlzIGRvbmUgZm9yCmZpbGVzIG9uIHBzZXVkbyBmaWxlc3lzdGVtcy4KCkEg
ZnVzZSBzZXJ2ZXIgdGhhdCB3YW50cyB0byBrZWVwIHRoZSBkYXRhIG9mIGl0cyBiYWNraW5nIGZp
bGVzIGluIG1lbW9yeQpjYW4gY3JlYXRlIHRoZW0gd2l0aCBPX1RNUEZJTEUgb24gYSB0bXBmcyB0
aGF0IGl0IG1vdW50cy4gU3VjaCBmaWxlcwpjYW5ub3QgYmUgc2VhbGVkLgoKRml4ZXM6IDQ0MzUw
MjU2YWI5NCAoImZ1c2U6IGltcGxlbWVudCBpb2N0bHMgdG8gbWFuYWdlIGJhY2tpbmcgZmlsZXMi
KQpDYzogc3RhYmxlQHZnZXIua2VybmVsLm9yZwotLS0KIGZzL2Z1c2UvYmFja2luZy5jIHwgMyAr
KysKIDEgZmlsZSBjaGFuZ2VkLCAzIGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9mcy9mdXNl
L2JhY2tpbmcuYyBiL2ZzL2Z1c2UvYmFja2luZy5jCmluZGV4IDRlNGZiODEwZGRhYTguLjI4N2E0
YjZlMTg1MjYgMTAwNjQ0Ci0tLSBhL2ZzL2Z1c2UvYmFja2luZy5jCisrKyBiL2ZzL2Z1c2UvYmFj
a2luZy5jCkBAIC0xMzgsNiArMTM4LDkgQEAgc3RhdGljIGludCBmdXNlX2JhY2tpbmdfb3Blbl9m
aWxlKHN0cnVjdCBmdXNlX2Nvbm4gKmZjLCBzdHJ1Y3QgZnVzZV9iYWNraW5nICpmYiwKIAlzdHJ1
Y3QgZGF4X2RldmljZSAqZGF4ZGV2OwogCWludCBlcnI7CiAKKwlpZiAoaW5vZGUtPmlfc2ItPnNf
ZmxhZ3MgJiBTQl9LRVJOTU9VTlQpCisJCXJldHVybiAtRUlOVkFMOworCiAJc3dpdGNoIChpbm9k
ZS0+aV9tb2RlICYgU19JRk1UKSB7CiAJY2FzZSBTX0lGUkVHOgogCQkvKiBUT0RPOiByZWxheCBD
QVBfU1lTX0FETUlOIG9uY2UgYmFja2luZyBmaWxlcyBhcmUgdmlzaWJsZSB0byBsc29mICovCg==
--00000000000041c8800661b80fee--

