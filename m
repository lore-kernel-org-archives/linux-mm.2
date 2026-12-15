Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3D443606A326
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 03:47:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=L7RzBMKi
Received: by kanga.kvack.org (Postfix)
	id 3CF5D6B05B2; Mon, 14 Dec 2026 22:47:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3A5636B05B3; Mon, 14 Dec 2026 22:47:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 294D56B05B4; Mon, 14 Dec 2026 22:47:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E97506B05B2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:47:08 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 6C4C51A05DC
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:47:08 +0000 (UTC)
X-FDA: 85544831736.28.462D83E
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	by imf06.hostedemail.com (Postfix) with ESMTP id 64FC3180005
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:47:06 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=L7RzBMKi;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf06.hostedemail.com: domain of souravpanda@google.com designates 209.85.160.170 as permitted sender) smtp.mailfrom=souravpanda@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797306426;
	b=1BB+sHB4Cxg1ol2OJGtZHgahaoVENNsI0gBnWfXxSnyokToTgLazWdM50xXTcCAvXSRFyp
	LvkMZ/I5GyXQDHrBDIGLHukIIkixUMo+XrYG04Zw1p+L8zoLPcuH/aX0UjEVRhDmJx94gz
	zLyf04eTNT2atlQgHWs25G4qsXFjmbU=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797306426;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZGPuFADxQAaa4mn8231KJsLQMEVe85Jtem05vtzywOk=;
	b=Kz7ivjkwpZkjNYB42TKA7lOGIUwjwz0kFhqPbfyrj4g6XS1LPxhgPrG2hBUY1OVHdF5tfq
	R9rgMX/K2H1wKIN8NuSbfFG5McpFVmJlV35IwDzyX5UvIhdo+uC6evnXSRDIQgY6phxcCm
	UKLdPktN7sr/DV62qLfo+sWdK+L9hhM=
ARC-Authentication-Results: i=2;
	imf06.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=L7RzBMKi;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf06.hostedemail.com: domain of souravpanda@google.com designates 209.85.160.170 as permitted sender) smtp.mailfrom=souravpanda@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55c7445cf85so152841cf.1
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 19:47:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797306425; cv=none;
        d=google.com; s=arc-20260327;
        b=CJg2BwftKJjIt8Olvv94mchWmfKXSBy5Wdm9IUU4WVVqIHFmKb7vsEnOsPN1ykZJLx
         ahQS88qHIj4Y0Fk7ZkoHOmMmOraB1MEscNx/qjaXZt/R67+4nd1UyrYmQhUZBwbhn8i4
         3mgZHBF8ifgUx3rsDVW1RQV7CRUc7vp0eTHMypBYX4BOoZoeO59xmY0m5QRf4bfGdzbd
         gzieQRp1i/u6pkgTpQ2RDL3GddM5iTYOMd2H2w7/kdOhrj33qssEcPj32n13Bhd2EU0l
         lESUPzx7/6Fn0womaPLJE8k3PEdwcodaWyys/R5QLpsbRRQgEV5YpCq+sLgSY7nvICig
         00Aw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZGPuFADxQAaa4mn8231KJsLQMEVe85Jtem05vtzywOk=;
        fh=hGiUsLpUjSvsAf6EOJF/UzpjJtV/nnjkQjAdmawdXhA=;
        b=RI1GwrWtmSABXjYWLLgIsVsst5aOng2tgikOOD0558PlQ5XkVTEE8i2vBU1pC8TyUN
         ull8t2U/XqvzWhNNKhV6oJASffgiZKfkoGnc4D3ACBAdvdAB8C6LbvW6nn+oCwQNn6sR
         wwlQgQ1NLAWhTiVhMCDTMyE2paJ8YixvfZ1bXuK9RRHWAG/AvMoAqZiqcjE9BlKJ+MCK
         O9xYYFL3V6NlFjrz/MQjEpLGFbolJiS2Hs5cLFNsrMRTj6v7FfHSmAVQmaGnt6ac3UNi
         +jwwR+8ndRxpx2kh6HJffXSbAJNrDi007675QWmGCbGiS+TjKQyfR/yb4qdVgYCDmEim
         UoMg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797306425; x=1797911225; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZGPuFADxQAaa4mn8231KJsLQMEVe85Jtem05vtzywOk=;
        b=L7RzBMKiZDHe4PgbeXInvQb5NyGAm/jLD0q68MegnPIvy0SpBrSZjJ5G7Lcajq6tad
         4zGHeGIfg3ozu6LYmoP7wqV65sQmdGeLjrsFBJXRFFIcI4q59XCHubhm/k+S7bIqF+4u
         USsBHyU3tFyIXDluhtkBqu6k+nNTzqZB+7OJ8T7T7TNPRcNJjkNdHtuNSh7feoGSQEum
         WJlESl8gdKkA3rNBqBbc0lNSk29HWV9Qclwwdh94I4vuxgwOzQT/qf6tt9NDWMgHYneM
         bYmLZyYguEJKFpx1T4rkZ0YvXws18TA7jH+q5audyDybjhNMIG6Fte1AGdg3ga55FQpZ
         bj4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797306425; x=1797911225;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZGPuFADxQAaa4mn8231KJsLQMEVe85Jtem05vtzywOk=;
        b=FvDjyS1LI0EfI7bSFbN2cQJ2yPADVJTuAiX+rJnaXlf7fBl8/0Z6I9819fuOpQtDRp
         YKLnoPgviJPvGtqH5V7mDx4337yq6J52gMJmY1BJPJxds3nIcNmiWCILWhIBpmimHadv
         71gcqYrzV8YRAy6VJ7LEFWqTP4elHk4SbKKNtUdjLzZiRV8vwkctC3yrmCzpdS4IJG3U
         +k6Gxai+JN23kkyhphu46EmHpYxtpUNUzsBcjzbxojvWjoc0opLuWftH+HJnEeq3C/0C
         6Dn89JTKMO1UX2tccDZ6xc6O7uFACaoF7fR+XjgLFdC7pp9E5RfOUNkgB3FAyWYdBtzk
         Rm2A==
X-Forwarded-Encrypted: i=1; AL+hErFeJkDXXuxGnwVT1y1Qs9/Xf+j6NKuWnLq/pAfTdfZ8aAOn5datLKUIedzi354ywwoa8QaCA+9OKQ==@kvack.org
X-Gm-Message-State: APuU4Z+4OiN/nxJ8GeDUWwadIYg0i9BVxdBwSSwaAvL5/UmohXHtC5vl
	QJ1OZQTvWcdjhuV9zJiZ0mzVZaat19ldK9TsU+jLs3K759qayycj/eb8l+2THT8gLuMPgHA5+DQ
	wU2nMJRQirMtRD5UP6rhPrubITkQJHdauU68SyGxj
X-Gm-Gg: AZFdTZdCkRw623xIfswtlzoK/bCPMKO90bahtPCSn3EXL4Dj/KkYPoxCLxDWqMR89xP
	lHp8uUkA6aBClE61oDfjWXbABJv529CDgzNQv8SyRLYpHqaMy+rWg6QrwU5/YXcg1M3/9eqjHPC
	GqkMf6Y4UfCmVRJTdk+sVf2EcM1gRnZN1J7TACARe6Q425a5mrJD7e2EQ5zODYr078oc+CpljUA
	PSuROnCJNEkLRtMAK82TzYpUk9vdyIqsQredHd3339HT/iZjq/ziC9YNK3jbuxVk5pfmcNsPM+k
	o81yzUYiJLM3CvqlXwRdJU6lLgCuQQetuissmUQmYR5xPRP/LTqs6QZOQkfKBXLhoe8YaqetDA9
	0kTZWCrghPnGdS8C3matdGnHljRKwTM4875x+87T/hgOqC753Lj12wkXe6ZLWJC2wVOLFqlea3w
	cwuw8rr6BUiKpvnKUDeVorFZfaGXFsvC2aGDKComquR8JonA==
X-Received: by 2002:a05:622a:992:b0:55e:369e:5cdb with SMTP id
 d75a77b69052e-5602f3acd0cmr6019451cf.16.1797306424799; Mon, 14 Dec 2026
 19:47:04 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214030448.2826328-1-souravpanda@google.com>
 <20261214030448.2826328-5-souravpanda@google.com> <20261214162237-mutt-send-email-mst@kernel.org>
In-Reply-To: <20261214162237-mutt-send-email-mst@kernel.org>
From: Sourav Panda <souravpanda@google.com>
Date: Mon, 14 Dec 2026 19:46:53 -0800
X-Gm-Features: Aa3M54o1Vjxn-evnOxdHY9-W5Gwj5_1pSlgIQzXy-9cZA0eQEmOHwN3Tw9G5kEc
Message-ID: <CANruzcRZB-kmLP=VWMR4cakSXWB8imVquJAcX+OAaxB886PEJw@mail.gmail.com>
Subject: Re: [PATCH 4/7] virtio_pmem: add VIRTIO_PMEM_F_DISCARD
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org, iweiny@kernel.org, jack@suse.cz, 
	xuanzhuo@linux.alibaba.com, shuah@kernel.org, david@kernel.org, 
	nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-api@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-23.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Stat-Signature: 6yi9gym3cqr8nh477fhecdwpqy6g6wf9
X-Rspamd-Queue-Id: 64FC3180005
X-HE-Tag: 1797306426-385062
X-HE-Meta: U2FsdGVkX1+bAlY4028wkGORZnpbiqoXv/hubY2+SGCp5WGkL0GJULfSx2yKKOnAfDhwgg8wd7bp9oz2PXGGO94dQHz7GimbbLukQT7NXsWt+GqwsBckwrYmYIBCvNeMfGbxdcTVvazv07i5KQAr0PzBq1WBCRLXH33a5y2c0ioT1PrcjTHxM1yvBU5EMmLJm20VvJ6v+o4s9RzKu/bjMGBnJ8cty329rfOepL7Iw9ms+Q9Pt6kQ3VC9yipTDJrnnCPP2MKeFyaTa/DR698u9ck0PiUCVN/87s0QZ8rEwtp8YYqBqEw1tJytTm1qf/8Mc2y3BRkqaOYQQGGp46VuVWkIfHkUPGKsg8C/pLlWnAx85xdEvZlkxkyUgSuN/c37C2NLsCbZw5zoSaY+SMmRMsJ2ThzeoEpBj0PqUcMmzloA6y8b0IJR6T/JgL8U6EHlDVSZ1g5pfYWl1YVfxd3pVrxHrJeDeU6l9+ESnJ/9VDd3bUEYR/k2BCTJvW05GJOjThm804mY35qkeduKDVZeYcowroekyNqnW950W8F8B+kyPaLfXrBNfGcHM1udb+FFB/vtjTbO/Ea54WjJTpy0lsE/n/3pUgNKhUnsCNLD+1JfVohxHx7n8GyFb544JcFdtzxbh3oiCID2VjO0cIeohmnynq/xRDTa+2LhlABlFOanHuZPw0fvLWei6A7sZEKURSYeet2Tep7GujzrtqEJZTghBC+7uS3fhEMnSd1W/dUpqkZrLArle8DYAEZMrhW1ppz7f8F9GYJiLnU1dFJc8dQuvxXnCZMdpqMKhXxJLc1KYdeb18xRNKVlclKsn5Vg28wNqiMn091jVsDkmLOFYEwyWekGL3yjSwQwHvigLTWuhuBljx3J547vhIrYTlnYG+9TDN/jAmXOY4gC7cX5TnOhqoYYA/Bz1cTNmwSdZnYODweRXJLGGjngtsPDAH3+D1mZJyGlHPLD3DDCovI
 HDYtbEvz
 lKDBKyfZjJP0+Z2DGzfube1M553jM8bB9Pg+5IGAF8aQDZgztlftJLl6e5Itx8zM2SZvsAvA7QfpjCQpRMzstjN0+fKljFqAHklFdFM/KYJBVF7S9se2Ly1CtX9UsJQmpAuGdmavqw1HyXFdFXG/1Y7rdhUlGHIl+fd/Gnycdr5RIRBHn4wD7T/rAa84WOlJkMobxbgTRwib8rsvZIrvU05zKs0Z5bVM8lZAmjho4zioyGeMXFs4QrFWS/0P5r2Pc8venjCG62w42bawWWl688D2dSDhqx4bc0A+yMHLdIP9zK2OOfabZssRQVUXRh60zrDigCwy6VLSLaifmchw5EJ3vLIybknH1C4MYMxrQLvtsAtJm9CmFNjRCDVEzmEGA146A393jVAjWy6MHMTgiX+Oo70cpKWlz6NbfPDvEK0TXtnZCrAEedz7Ld4Eiti4DDXm48YIp2v1NaVZGb9I8141M++iI01b6Vg8Fssdm+caozy7z6Y1UCRxPLOuTWQmO7lLzcRSgCckXO9scqLQUjioYPAsApew7GmfRiTu2MPuxoTn+UVqFpsvQgScoqIwv0YLk6qVPMGLm/30pbf5T8q/QTBHb8YwiMsgrXOech5ASMngZZmhhGwyl1bUiE7Icrp7MNaGZE9vdZTLgskv9870bmQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 1:23=E2=80=AFPM Michael S. Tsirkin <mst@redhat.com>=
 wrote:
>
> On Mon, Dec 14, 2026 at 03:04:45AM +0000, Sourav Panda wrote:
> > A virtio-pmem guest can ask the host to flush the region, but it cannot
> > tell the host that part of the region is no longer needed.  The host ha=
s
> > to preserve every page the guest ever touched for as long as the device
> > exists.
> >
> > Add a discard request, negotiated with a new feature bit
> > VIRTIO_PMEM_F_DISCARD.  The device advertises two config fields:
> > discard_granularity, the alignment in bytes that offsets and lengths
> > must respect, and max_discard_extents, the number of extents it accepts
> > per request.  A request carries a count followed by {offset, len}
> > extents relative to the start of the region.  The device validates ever=
y
> > extent before it releases anything and completes the request once all
> > of them are released, after which the guest reads zeroes from those
> > ranges.  The status word, so far only zero or non-zero, gets named
> > values so the device can tell an invalid request from an I/O error.
> >
> > The driver does not trust the advertised values.  A granularity that is
> > not a power of two or is smaller than PAGE_SIZE, or an extent count of
> > zero, turns the feature off, both when features are validated and when
> > the config is read again in probe.  A discard status the driver does no=
t
> > know is treated as -EIO.  Flush is unchanged and still turns any non-ze=
ro
> > status into -EIO.
> >
> > Discard requests go through virtio_pmem_submit() like flushes and are
> > serialized with them by flush_lock.  A call with more ranges than the
> > device accepts is split into several requests, so a failure part way
> > through leaves the earlier requests applied.
> >
> > The request is installed as the discard operation of the nd_region, so
> > device-dax can use it in a later patch without knowing about virtio.
> >
> > Signed-off-by: Sourav Panda <souravpanda@google.com>
> > ---
> >  drivers/nvdimm/nd_virtio.c       | 81 +++++++++++++++++++++++++++++++-
> >  drivers/nvdimm/virtio_pmem.c     | 31 ++++++++++++
> >  drivers/nvdimm/virtio_pmem.h     |  5 ++
> >  include/uapi/linux/virtio_pmem.h | 49 ++++++++++++++++++-
>
> Please note any changes to this file need to be
> accompanied by a virtio spec patch and sent to
> virtio TC mailing list.
>
> We do not want feature bit conflicts, they are way too painful.
>

Yep, my apologies. Thanks for the guidance. Here you go:

https://lore.kernel.org/all/20261215034222.3075178-1-souravpanda@google.com=
/

>
> >  4 files changed, 163 insertions(+), 3 deletions(-)
> >
> > diff --git a/drivers/nvdimm/nd_virtio.c b/drivers/nvdimm/nd_virtio.c
> > index b99679611f5c8..1b13d68f2ca0c 100644
> > --- a/drivers/nvdimm/nd_virtio.c
> > +++ b/drivers/nvdimm/nd_virtio.c
> > @@ -38,7 +38,7 @@ static bool virtio_pmem_req_done(struct virtio_pmem_r=
equest *req)
> >
> >  static void virtio_pmem_complete_err(struct virtio_pmem_request *req)
> >  {
> > -     req->resp.ret =3D cpu_to_le32(1);
> > +     req->resp.ret =3D cpu_to_le32(VIRTIO_PMEM_RESP_TYPE_EIO);
> >       virtio_pmem_signal_done(req);
> >  }
> >
> > @@ -128,7 +128,7 @@ void virtio_pmem_host_ack(struct virtqueue *vq)
> >       while ((req_data =3D virtqueue_get_buf(vq, &len)) !=3D NULL) {
> >               virtio_pmem_clear_inflight(vpmem, req_data);
> >               virtio_pmem_wake_one_waiter(vpmem);
> > -             if (READ_ONCE(vpmem->broken))
> > +             if (READ_ONCE(vpmem->broken) || len < sizeof(req_data->re=
sp))
> >                       virtio_pmem_complete_err(req_data);
> >               else
> >                       virtio_pmem_signal_done(req_data);
> > @@ -138,6 +138,22 @@ void virtio_pmem_host_ack(struct virtqueue *vq)
> >  }
> >  EXPORT_SYMBOL_GPL(virtio_pmem_host_ack);
> >
> > +/* Translate a VIRTIO_PMEM_RESP_TYPE_* wire status into an errno. */
> > +static int virtio_pmem_resp_to_errno(u32 ret)
> > +{
> > +     switch (ret) {
> > +     case VIRTIO_PMEM_RESP_TYPE_OK:
> > +             return 0;
> > +     case VIRTIO_PMEM_RESP_TYPE_EINVAL:
> > +             return -EINVAL;
> > +     case VIRTIO_PMEM_RESP_TYPE_ENOTSUP:
> > +             return -EOPNOTSUPP;
> > +     case VIRTIO_PMEM_RESP_TYPE_EIO:
> > +     default:
> > +             return -EIO;
> > +     }
> > +}
> > +
> >  /*
> >   * Submit one request buffer to the device and wait for the host to co=
mplete
> >   * it.  Takes ownership of @req_data and drops the caller's kref befor=
e
> > @@ -282,6 +298,67 @@ static int virtio_pmem_flush(struct nd_region *nd_=
region)
> >       return status ? -EIO : 0;
> >  }
> >
> > +struct virtio_pmem_discard_request {
> > +     struct virtio_pmem_request base;
> > +     struct virtio_pmem_discard_req dreq;
> > +};
> > +
> > +/* virtio_pmem_req_release() frees the allocation through &base */
> > +static_assert(offsetof(struct virtio_pmem_discard_request, base) =3D=
=3D 0);
> > +
> > +/**
> > + * virtio_pmem_discard - ask the host to release the backing of ranges
> > + * @nd_region: region created by virtio_pmem_probe()
> > + * @ranges: physical address ranges (inclusive end), validated by
> > + *          nvdimm_discard()
> > + * @nr: number of ranges
> > + *
> > + * Sends the ranges in requests of at most vpmem->max_discard_extents
> > + * extents.  The host releases all extents of a request, or none if it
> > + * rejects one, before completing it; the ranges then read back as zer=
oes.
> > + * A failure leaves the requests sent before it applied.
> > + *
> > + * Return: 0 on success, -ENOMEM, or the error reported by the host.
> > + */
> > +int virtio_pmem_discard(struct nd_region *nd_region, const struct rang=
e *ranges,
> > +                     unsigned int nr)
> > +{
> > +     struct virtio_device *vdev =3D nd_region->provider_data;
> > +     struct virtio_pmem *vpmem =3D vdev->priv;
> > +     struct virtio_pmem_discard_request *vreq;
> > +     unsigned int i, chunk;
> > +     u32 status;
> > +     int err;
> > +
> > +     for (; nr; ranges +=3D chunk, nr -=3D chunk) {
> > +             chunk =3D min(nr, vpmem->max_discard_extents);
> > +             vreq =3D kzalloc(struct_size(vreq, dreq.extents, chunk),
> > +                            GFP_NOIO);
> > +             if (!vreq)
> > +                     return -ENOMEM;
> > +
> > +             vreq->dreq.type =3D cpu_to_le32(VIRTIO_PMEM_REQ_TYPE_DISC=
ARD);
> > +             vreq->dreq.count =3D cpu_to_le16(chunk);
> > +             for (i =3D 0; i < chunk; i++) {
> > +                     vreq->dreq.extents[i].offset =3D
> > +                             cpu_to_le64(ranges[i].start - vpmem->star=
t);
> > +                     vreq->dreq.extents[i].len =3D
> > +                             cpu_to_le64(range_len(&ranges[i]));
> > +             }
> > +
> > +             err =3D virtio_pmem_submit(vpmem, &vreq->base, &vreq->dre=
q,
> > +                                      struct_size(&vreq->dreq, extents=
,
> > +                                                  chunk), &status);
> > +             if (err)
> > +                     return err;
> > +             err =3D virtio_pmem_resp_to_errno(status);
> > +             if (err)
> > +                     return err;
> > +     }
> > +     return 0;
> > +}
> > +EXPORT_SYMBOL_GPL(virtio_pmem_discard);
> > +
> >  static void virtio_pmem_flush_work(struct work_struct *work)
> >  {
> >       struct virtio_pmem_flush_work *flush;
> > diff --git a/drivers/nvdimm/virtio_pmem.c b/drivers/nvdimm/virtio_pmem.=
c
> > index 3e06ff34c4afc..f654c4b0af283 100644
> > --- a/drivers/nvdimm/virtio_pmem.c
> > +++ b/drivers/nvdimm/virtio_pmem.c
> > @@ -45,9 +45,22 @@ static void virtio_pmem_del_vqs(struct virtio_pmem *=
vpmem)
> >       vpmem->req_vq =3D NULL;
> >  }
> >
> > +/* Read the discard parameters; false if the device advertises unusabl=
e ones */
> > +static bool virtio_pmem_discard_config(struct virtio_device *vdev,
> > +                                    u64 *granularity, u32 *max_extents=
)
> > +{
> > +     virtio_cread_le(vdev, struct virtio_pmem_config, discard_granular=
ity,
> > +                     granularity);
> > +     virtio_cread_le(vdev, struct virtio_pmem_config, max_discard_exte=
nts,
> > +                     max_extents);
> > +     return nvdimm_discard_granularity_valid(*granularity) && *max_ext=
ents;
> > +}
> > +
> >  static int virtio_pmem_validate(struct virtio_device *vdev)
> >  {
> >       struct virtio_shm_region shm_reg;
> > +     u64 granularity;
> > +     u32 max_extents;
> >
> >       if (virtio_has_feature(vdev, VIRTIO_PMEM_F_SHMEM_REGION) &&
> >               !virtio_get_shm_region(vdev, &shm_reg, (u8)VIRTIO_PMEM_SH=
MEM_REGION_ID)
> > @@ -56,6 +69,13 @@ static int virtio_pmem_validate(struct virtio_device=
 *vdev)
> >                               VIRTIO_PMEM_SHMEM_REGION_ID);
> >               __virtio_clear_bit(vdev, VIRTIO_PMEM_F_SHMEM_REGION);
> >       }
> > +     if (virtio_has_feature(vdev, VIRTIO_PMEM_F_DISCARD) &&
> > +         (!vdev->config->get ||
> > +          !virtio_pmem_discard_config(vdev, &granularity, &max_extents=
))) {
> > +             dev_notice(&vdev->dev,
> > +                        "invalid discard config, disabling discard\n")=
;
> > +             __virtio_clear_bit(vdev, VIRTIO_PMEM_F_DISCARD);
> > +     }
> >       return 0;
> >  }
> >
> > @@ -66,6 +86,8 @@ static int virtio_pmem_probe(struct virtio_device *vd=
ev)
> >       struct virtio_pmem *vpmem;
> >       struct resource res;
> >       struct virtio_shm_region shm_reg;
> > +     u64 granularity;
> > +     u32 max_extents;
> >       int err =3D 0;
> >
> >       if (!vdev->config->get) {
> > @@ -133,6 +155,14 @@ static int virtio_pmem_probe(struct virtio_device =
*vdev)
> >       }
> >
> >       ndr_desc.flush =3D async_pmem_flush;
> > +     /* The config is read again here, so it is checked again */
> > +     if (virtio_has_feature(vdev, VIRTIO_PMEM_F_DISCARD) &&
> > +         virtio_pmem_discard_config(vdev, &granularity, &max_extents))=
 {
> > +             vpmem->max_discard_extents =3D
> > +                     min_t(u32, max_extents, ND_DISCARD_MAX_RANGES);
> > +             ndr_desc.discard =3D virtio_pmem_discard;
> > +             ndr_desc.discard_granularity =3D granularity;
> > +     }
> >       ndr_desc.provider_data =3D vdev;
> >       set_bit(ND_REGION_PAGEMAP, &ndr_desc.flags);
> >       set_bit(ND_REGION_ASYNC, &ndr_desc.flags);
> > @@ -219,6 +249,7 @@ static int virtio_pmem_restore(struct virtio_device=
 *vdev)
> >
> >  static unsigned int features[] =3D {
> >       VIRTIO_PMEM_F_SHMEM_REGION,
> > +     VIRTIO_PMEM_F_DISCARD,
> >  };
> >
> >  static struct virtio_driver virtio_pmem_driver =3D {
> > diff --git a/drivers/nvdimm/virtio_pmem.h b/drivers/nvdimm/virtio_pmem.=
h
> > index 81082a4a215b3..82377a1ffe902 100644
> > --- a/drivers/nvdimm/virtio_pmem.h
> > +++ b/drivers/nvdimm/virtio_pmem.h
> > @@ -68,10 +68,15 @@ struct virtio_pmem {
> >       /* Memory region information */
> >       __u64 start;
> >       __u64 size;
> > +
> > +     /* Extents per discard request, set if VIRTIO_PMEM_F_DISCARD is u=
sed */
> > +     u32 max_discard_extents;
> >  };
> >
> >  void virtio_pmem_host_ack(struct virtqueue *vq);
> >  void virtio_pmem_mark_broken(struct virtio_pmem *vpmem);
> >  void virtio_pmem_drain(struct virtio_pmem *vpmem);
> >  int async_pmem_flush(struct nd_region *nd_region, struct bio *bio);
> > +int virtio_pmem_discard(struct nd_region *nd_region, const struct rang=
e *ranges,
> > +                     unsigned int nr);
> >  #endif
> > diff --git a/include/uapi/linux/virtio_pmem.h b/include/uapi/linux/virt=
io_pmem.h
> > index ede4f3564977d..2698f7a7410a2 100644
> > --- a/include/uapi/linux/virtio_pmem.h
> > +++ b/include/uapi/linux/virtio_pmem.h
> > @@ -17,6 +17,11 @@
> >  /* Feature bits */
> >  /* guest physical address range will be indicated as shared memory reg=
ion 0 */
> >  #define VIRTIO_PMEM_F_SHMEM_REGION 0
> > +/*
> > + * Device supports VIRTIO_PMEM_REQ_TYPE_DISCARD: the guest can ask the=
 host
> > + * to release the backing store of ranges of the pmem region.
> > + */
> > +#define VIRTIO_PMEM_F_DISCARD 1
> >
> >  /* shmid of the shared memory region corresponding to the pmem */
> >  #define VIRTIO_PMEM_SHMEM_REGION_ID 0
> > @@ -24,12 +29,29 @@
> >  struct virtio_pmem_config {
> >       __le64 start;
> >       __le64 size;
> > +     /*
> > +      * Valid when VIRTIO_PMEM_F_DISCARD is negotiated:
> > +      * @discard_granularity: power-of-2 byte alignment (>=3D PAGE_SIZ=
E) for
> > +      *   discard extent offsets and lengths.
> > +      * @max_discard_extents: maximum number of extents per discard re=
quest,
> > +      *   1..65535 (virtio_pmem_discard_req.count is 16 bits wide).
> > +      */
> > +     __le64 discard_granularity;
> > +     __le32 max_discard_extents;
> > +     __le32 reserved;
> >  };
> >
> >  #define VIRTIO_PMEM_REQ_TYPE_FLUSH      0
> > +#define VIRTIO_PMEM_REQ_TYPE_DISCARD    1
> > +
> > +/* Host return status (struct virtio_pmem_resp.ret) */
> > +#define VIRTIO_PMEM_RESP_TYPE_OK     0
> > +#define VIRTIO_PMEM_RESP_TYPE_EIO    1
> > +#define VIRTIO_PMEM_RESP_TYPE_EINVAL 2
> > +#define VIRTIO_PMEM_RESP_TYPE_ENOTSUP        3
> >
> >  struct virtio_pmem_resp {
> > -     /* Host return status corresponding to flush request */
> > +     /* Host return status corresponding to the request */
> >       __le32 ret;
> >  };
> >
> > @@ -38,4 +60,29 @@ struct virtio_pmem_req {
> >       __le32 type;
> >  };
> >
> > +struct virtio_pmem_discard_extent {
> > +     /* byte offset relative to the start of the pmem region */
> > +     __le64 offset;
> > +     /* number of bytes, non-zero */
> > +     __le64 len;
> > +};
> > +
> > +/*
> > + * VIRTIO_PMEM_REQ_TYPE_DISCARD request.  Offsets and lengths must be
> > + * multiples of virtio_pmem_config.discard_granularity, and @count mus=
t be
> > + * in 1..virtio_pmem_config.max_discard_extents.  The device validates=
 every
> > + * extent before releasing any backing store (e.g. fallocate(FALLOC_FL=
_PUNCH_HOLE)
> > + * on the host file) and only completes the request once all extents h=
ave
> > + * been released; subsequent guest reads of the ranges return zeroes.
> > + */
> > +struct virtio_pmem_discard_req {
> > +     /* VIRTIO_PMEM_REQ_TYPE_DISCARD */
> > +     __le32 type;
> > +     /* reserved, must be zero */
> > +     __le16 flags;
> > +     /* number of valid entries in @extents */
> > +     __le16 count;
> > +     struct virtio_pmem_discard_extent extents[];
> > +};
> > +
> >  #endif
> > --
> > 2.98.0.rc1.278.g4ba0cf19fe-goog
> >

