Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E54A1606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 01:34:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DIbYX1Yq
Received: by kanga.kvack.org (Postfix)
	id 8EF4A6B05F8; Wed,  9 Dec 2026 20:34:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8C5C96B05F9; Wed,  9 Dec 2026 20:34:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7DBD36B05FA; Wed,  9 Dec 2026 20:34:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 53F3F6B05F8
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 20:34:36 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 8CD001205F6
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:34:31 +0000 (UTC)
X-FDA: 85526353542.19.6694362
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id 9BE724000F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:34:29 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DIbYX1Yq;
	spf=pass (imf12.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796866469;
	b=5tsxWfdaSuwniMIKW2WBhKdJOA91gSu9xQ3MXmmb7XMLQY7EnCSG7DBNl2noZxezVHhZxx
	JQL2wzF99VNgVlgkWVJM1oTO42cGmH1ChjlpmVSoYkRKOGoznWUhTFLsT9hjy1IiQNsJls
	zYco4IOSEDVc0vTSkyQZP83ilbRQoXE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796866469;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7QTBU1PqI/bPtDcJH0HMMZ7bWJ/tfFRujVcBalMnujA=;
	b=I2PcVyyZh+JxmxzWrNDmBplX9jSBEmZqKiVjZYqMa4XURKWDl1mWgB+iYf9gDETOe4jJb4
	2TC1Vvi2eK+6UaEOR4uqKRt2GUTbn3W4fMmYqjQA4q4Jj7Wd2206kMESWwTH7e5ICcKham
	t6EGf7V7NN0It1b4HNXOMoIPOQsYTds=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DIbYX1Yq;
	spf=pass (imf12.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7D1C144F50
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:34:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 621311F00A07
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:34:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796866468;
	bh=7QTBU1PqI/bPtDcJH0HMMZ7bWJ/tfFRujVcBalMnujA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=DIbYX1Yqe/TWfm5U6XDyAXfpUsjM4eGPBZweObBuTc6Y72IGAQyRyuIuqpDVFG34O
	 q9LbDidFrFjHOb/QN8pUl6FP0CxpNfv3qUqC4gC0Sl4Rj5Tjbmenc4iokkVuJxKkyS
	 dMwTORnN70y2IqTsQbNdD3yebIyJ54kN59qO3pAlRxQ1t6K+qEioalQC2DiM2iRf08
	 MG+raQ7PZf2ep5RPHr/xStOQSXInAdi6HeNL4pZ9aaxVQUjaL32IYO0VAxriAxQDt8
	 CDO/dwrh8Eug/+XvGfYHkEPOe4zyMNLppg1rlwv/acU/Rj+Rl45keWpVsHOWX2yoed
	 fWwpNZTUhbi6g==
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c553eed3da8so196045266b.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 17:34:28 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFOcgR3G6WVeauQTcrAVKudOqiIVTK1DiahH8z7uLYFCIoPotdNNELGij/6KB39H3EYUaIknSPIEQ==@kvack.org
X-Gm-Message-State: AB4q+uFSou2+uqe3+VsMB3m262IBf6MaBZb9D4l8V2ROqemQnFm7qVkG
	QJ+Znw1RlzwVWFM7BRUy4rdcK0F75IWVe7WeTFMui9y0DZqZDthrCNKK8uLqppu0+8tHIbZoJQz
	QjLDPWUtgytRlT5pQ59SxR4z18hT1rO8=
X-Received: by 2002:a17:907:7291:b0:c52:53ea:2383 with SMTP id
 a640c23a62f3a-c55966e7e93mr342285066b.42.1796866467341; Wed, 09 Dec 2026
 17:34:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207115852.49249-1-senozhatsky@chromium.org>
 <axiIkDkzZaxRyK8-@google.com> <axi2jKUf0NQkPjeR@google.com>
 <CAO9r8zMfEDMMN+20KYOnP+bMq4=W0pQn_BPGMg_Kh6O=3ffgvw@mail.gmail.com>
 <axjegZk9ga61L2n3@google.com> <CAO9r8zPWa6_V54YwrpkJpz8KbO5h8FnNPRfj8QuqLQANc+cC-g@mail.gmail.com>
 <axoA8280qlc5-gcN@google.com>
In-Reply-To: <axoA8280qlc5-gcN@google.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Wed, 9 Dec 2026 17:34:13 -0800
X-Gmail-Original-Message-ID: <CAO9r8zNh+jqk0gwUq8n=W8OE8McM-MJh-Wr1zP=Mqo+=DhttvQ@mail.gmail.com>
X-Gm-Features: Aa3M54oa3-tl6NQuDWYlQ20Jzfdju1Y04O8QVsuR-g9NEM0GmGlEZ3_uqlHwTzY
Message-ID: <CAO9r8zNh+jqk0gwUq8n=W8OE8McM-MJh-Wr1zP=Mqo+=DhttvQ@mail.gmail.com>
Subject: Re: [RFC PATCH v3 0/5] zsmalloc: replace shrinker with deferred compaction
To: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Nhat Pham <nphamcs@gmail.com>, 
	Barry Song <baohua@kernel.org>, Brian Geffon <bgeffon@google.com>, Minchan Kim <minchan@kernel.org>, 
	Richard Chang <richardycc@google.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Xueyuan Chen <xueyuan.chen21@gmail.com>, 
	Xueyuan Chen <xueyuan.chen@vivo.com>, Nanzhe Zhao <nzzhao@126.com>, linux-kernel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 9BE724000F
X-Stat-Signature: 7gx1h9rpzkfwxscuaksumpdwe9mic3ok
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796866469-906389
X-HE-Meta: U2FsdGVkX1/vu3qNpFc0cklypMDz82U9ohx9XtkT26xYlzZhykUw9w0SqtQX8PqPLnw3BFnaNc2fTu4LI5wyr476vu+9yzfkW660R2cfc8RmDRLybhaZXVArTOIxoilg+0oxUSRwxuSwSx89/HjvvvWjbMCKaGIp/AsRgTiQG8DmLQnUauNfRAfwMiS28cSCoVxhqXZPWt+pLQPu8mH7VSCpAC2yqw1WtvB4XiqmxziFue2OtqDyevUlYDdvLP44ma8n3vyTmJwFScQB7MpNJ87vzXkNj+GduBcxjL1l89DaQIq3tx/lrVn6uT7MrA+QFL7lKSeL8FfzcPsZcD+0ASMQQWYk9mUMBuC0POAjsufc+UTF9kzKO54aBROiflbYp0XXRuyJokCJKW+l74+K5O7nEean0QqVLfWWIsxg7XfOv51n2B08KW+wIO1w4c1m5QeSG97lgRDiXUT6rTPI+ReyCpO1ZIPDPAmgROhkStcGXhMZvdiOKwFhVD6oO+JseDxPz9A3y8ieBNZQRnNKzN00SRd8v4Du3bQ04OrckqDCIB4IIS6Qq3xp1EQ3cagkOAfwQ8FclgTB+Zjn9yAQhiwu9cnK9RPzpq7LCIVtiytnG9GDcZmTICUISED8EcOjIpkcwPniiNEUfpqRO6WlF1jsqDOiH5e6XOF+CtCPQjBNlM8eAtCIjp5N1Uw+inauYzuiDMRm/CBWQZqLfyfdiOcKJl8iEKaZ/xIWTrtdgu6zKNBTASPkMBBqvdQkhsKtkgD/dVMmMdcMeGNIDHd1iap52ebMgWSeltWxFjsAJ+S4flyQdCftziQ0Vsz81KqRqfBRHrYpUUV8vp3/DjlWnUkhq+8IIdy1mLzcMzhx98YGRSvO1zUGgReQebAOwqQ3Xw3A5T7blaCgUK8VBQ7tXF/uX1jWEfDR2A5TDaZK9NrQ4B74cBmaNjC9/455h801sO5JzvJcEoTPFdViUR4
 lkEokv/p
 jqFfWqW0W8EbKK82o0rX27nXNR/MecIui9OWvrkcGvgtB+8Li9PBLf34dJySXVYYH+NgEMn4WiWgBmOYaq1itie26NOx7YROtEykzPN0QDtSLcLkGaC1DZsx5J2QMBmW9yrZ7M6odIT1X89KoTStcQinrh3bs55Cz7JGAedOV2eFvi2ZuYbgVSBZnVXaVoNAFV1QgbtCSInR9oqdvay06u+8ePhngS/qWqzjDc4GRQhORGpowB1X9QMtATbttU7U4ZeaXVW/fih8GCyQFMg8QgxASHgfW2txd8zcHRv73NqkEc1Y4lhvm/gu8xKtx+ydtC0UooBtUaI2NP4KfjzUT9C5d7uN1WpmiDBL5vFirsvsBjYe+hpBW7PN7OM1lxRdxQx6PfBJZ6LI+BTlFG+veOLZd2CozgIm++ldq/uCVPa2pIlAXfD5g5h4XhwSmnn+7LXaMiiyfdeiKR4+I7s3BkNOaOBeEiHABA5K8q7YhhqEu4y8gSAgTZutx9h//ue/dB6N77CC0LoYTQx2ABl9dwsC/klJ6AmYRBEqCcJa0JxhRDAwHN8E5oLI5zFesvd83+afnZPLkqy/A0taDnANRAAYjb7CabBXUzcoy/3nu8qVJ//I=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 9, 2026 at 5:33=E2=80=AFPM Sergey Senozhatsky
<senozhatsky@chromium.org> wrote:
>
> On (26/12/09 10:19), Yosry Ahmed wrote:
> [..]
> > > Sure, I understood what you meant.  I need to think about it.
> > > Primarily the concern is that maybe a completely different
> > > sysfs path will require some SElinux, etc. policies changes,
> > > but I know nothing about that.
> > >
> > > I am not opposed to the idea.  We traditionally had everything as
> > > zram knobs, but maybe we can fork out zsmalloc-specific ones.
> >
> > My main concerns are duplicating the knobs between zswap and zram, and
> > if we somehow allow another backend in zswap again (very unlikely), a
> > zsmalloc-specific knob could be problematic.
>
> Sure, there are some benefits.  It's not off the table yet.
>
> > What if we start off putting it under zsmalloc's debugfs directory?
> > Then we can promote it to sysfs once we hash this out. WDYT?
>
> I think many embedded setups don't enable debugfs as such, so it
> likely is worse than new sysfs path.

I assume not everyone will need to tune this, at least not rightaway? :)

