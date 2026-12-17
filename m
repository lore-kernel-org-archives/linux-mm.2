Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 04644606A680
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 18:47:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kwm0fBPy
Received: by kanga.kvack.org (Postfix)
	id E50C16B05F8; Thu, 17 Dec 2026 13:47:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E27E86B05F9; Thu, 17 Dec 2026 13:47:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D3CF16B05FA; Thu, 17 Dec 2026 13:47:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 6EA266B05F8
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:47:47 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 126701A03E7
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:47:47 +0000 (UTC)
X-FDA: 85554358974.15.BB077CC
Received: from mail-vk1-f180.google.com (mail-vk1-f180.google.com [209.85.221.180])
	by imf09.hostedemail.com (Postfix) with ESMTP id 16196140013
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:47:44 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=kwm0fBPy;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf09.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.221.180 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797533265;
	b=gxA68MecwlTEkOxefflCh+qqpnBdq8qsMk34/CIiEp2vGVVMlj35A6HTN01+PPBjyJyPTr
	ZzRDrvduHavJFK7r9nlfipbpGw9QfJKcw5kyjPzwXExsa3RJyl5iVt9er8yVsjtyKWvYG0
	APVEkvgMVEsfPWzq47StTYFE8OowUyo=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797533265;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kYh184frc1uylrWctKAyOGsmGaau+CK4u6S/ATHN9Pg=;
	b=rMSKB3PqzLkFtl+Rrn/qfXT5LunG3nFy82KmkZmnCmMqf0txAAeu5VE8zrVEFRlsB6VWL+
	2bhNBfcpbsXiqXCR8bn5cax369XXc2XpEBdx//M+uUJwr4kCNvKbb7EkHQtbZTj07VAqRV
	9CihLc9CNAm/5PTRoIXbfExBb+PHZc4=
ARC-Authentication-Results: i=2;
	imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=kwm0fBPy;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf09.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.221.180 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-vk1-f180.google.com with SMTP id 71dfb90a1353d-5f03f54a003so695001e0c.1
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:47:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797533264; cv=none;
        d=google.com; s=arc-20260327;
        b=bfjYSjhYFaWlFvIcW4Jf5UqgdYEqwT/DJuNhluACDQyO/UBcqZKc27gcLfBwKGxZI8
         BSr8nvVlnTQF6hFR1g72rNoGtsR/DIc8JviZ0zs7bqCpjF9vK7QIZ+Ao3+wyTkjfGI/F
         NjlxoKnJTBpsbdukVO5dRIfsSP1bOcbUpq+ZknylvsuHB2Gbkyl6yeSQ3rGYdfpWWhU3
         t8/5hA9TXg58PGryfE2Gs73ra4vyBfN34efl6oVMK/N8WSOdZHPQdrvx+MDavrvPhQnZ
         CLDM0cMQCgS8FPs1xEhWes6VIoHmXg4NyhWfElhz3VpHh20uLRjRW7ssBh2RoN77Qjwm
         czwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kYh184frc1uylrWctKAyOGsmGaau+CK4u6S/ATHN9Pg=;
        fh=0AHtZSO1T04IJv5ku4ritrwmZeM6Funwj5rN6Yt9VpM=;
        b=nX/oHZIRshjD5iY778KRbp3qU+SSfZ7iYhV8Jl0Gb8UHJt9b2tkELcysvFuT3Ah9uP
         huoE5srqVoRgTB+LPB89tIN4zXWOgMwLuzWnnPiy/XG6SisaL15nrs7TV2LosXExC31k
         8SLmCmk3I1ID79u7B2GOKSnztmZSuu8iEXGHxUKzmDzuuj4F55tU5sMNtGIJ4r47Q0dV
         eCuoJfj/pJEzJH73mj2guBR+c11gPOQLvb/BEsNHN8mnDmtVg9gmkDXqKMzyr7ZO181z
         XZ6gEg2t8CcmDDEk7bIoUNVtEPjcO2xGI13ZsvdI4K24DyvzM6/eZ03vYrE3rkGHqaBr
         PU6A==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533264; x=1798138064; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kYh184frc1uylrWctKAyOGsmGaau+CK4u6S/ATHN9Pg=;
        b=kwm0fBPypY9qAjuqFs6LtZ5gdMD4MBxKcD3PjEcYIt0K9bVlteqD6IoQuXBgBFuU6R
         M8yTGCTqQvl1BHdZeQQX2nC4ANBJVJkwGzIcuKzbPhOJgzkLAiI6T0IyiSQiDplP+xeZ
         nL3D1Sfq4j5RISSNlJOWxe7eCLoV3bWbTcxkUKsKdlXt40+cTMkLoH9GNSIxrqe5w3+C
         P9D7c3rVezrOQvIbNfo6ns01RQLjng5xEtbkvw4reiuiwSEA5UCgFSeKF3SaOCRg5RYt
         ZipWyKjZ14BmCCSHRb6k43CGsUpNUYb9cSOATOCT/vEqMZAS+vu7cuF28Qa+XImrrB4o
         k65w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533264; x=1798138064;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kYh184frc1uylrWctKAyOGsmGaau+CK4u6S/ATHN9Pg=;
        b=2RVC/iKr/2jWCNq1JAyEtNYNr+thlPukbHTc6cgySNAuCwmlAKV8D/HBnhniqS3CvL
         U/L+ss2F/ifdaznn2AxClClIYU1ieKkLDF8iCYPb01T+YGcEuDTZqnNc7uDNkM9giKmw
         7RSHCdiSEzg+JR/ztDlfRA+8pl6+2z1QjZn/yf2PCXq25lNG0e9TNlGl7/z9VJRRj+R/
         a/mWeoIJJNd8W3Lf0MPxb+8CUXuIIYsEJbMlCbXjfQ2OB0qpYoPHY68pMV7MIEdOBgrP
         UyICt6tdrtFzRBgDFn3D332yBn01nyuJ140kMLxoZnViSx6N2ciGD6bZG7U1KNkkhKBO
         9+Bg==
X-Forwarded-Encrypted: i=1; AL+hErHtfIEQ8JB1lwtVYd8dc+T0R9sWbX4/xVIX9UMpBBKvC1xqA0DQnAgkEm2jyuBgPp4LxJX1MW81Lw==@kvack.org
X-Gm-Message-State: AB4q+uFs58FVd+LGRY1fnXq6CW+JL3Qz4/jq7EHU7n4kTR3Z4kny90it
	dF5g2/Q1aN/ePTW5RkrR1fZsxzPVt9fAlCklG0+RF6DNqk5fGo1bbL33s/MgVjEFPvvG1d3ixdS
	/RiqkKSZJppkOPYN5nYe7smxGbUx5oc8=
X-Gm-Gg: AZFdTZcr5GB6Lge2zDBsdIN/Omvb1ih+uGNssnaFchcy5TrusjEvtSo3JKdnczx9IFy
	89zrJYNR40TogjSDpqj3EBss0fTfCuICg/zt9yM3vf5m35mZpSGNQs0tz6ge2PmwyvGQWQPwNws
	0RV35lkcJCSSxcH1+MOsxveoXc66u3OpeIiCRDgUapthhgH0MlLum6v9HcTIh7WV7rD80GtWljs
	zM0h0jLXCjbRH309y7AVRUtaZT4EVfjCaHQ99enwQh1sQ9IOoaxmkFEWYxc4fU9je2iRDSWZPvX
	4tytBT95DiBnqHVeELjCVWd1pNHXaLQGBtNcfhfs29cTDqqFAAg8XmyQI9g37WwaiR9pFLuu0nD
	JoUwKo29SKF9whg2Nm7VsM7ebbG31hAH6ECfv4OIXjryOexAhmWYTAZ2jJMaBm3X4V9EvZoMTZI
	vplpFwjF4n11gUHpU0
X-Received: by 2002:a05:6122:3303:b0:5f0:d45:46c with SMTP id
 71dfb90a1353d-5f1bfcd33camr1645017e0c.15.1797533264183; Thu, 17 Dec 2026
 10:47:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
 <20261211-mempolicy-fixes-v1-5-25d5529aa0d6@gourry.net> <20261217124932.500509-14-joshua.hahnjy@gmail.com>
 <179752627825.2329398.1424373411132672183.b4-reply@b4>
In-Reply-To: <179752627825.2329398.1424373411132672183.b4-reply@b4>
From: Joshua Hahn <joshua.hahnjy@gmail.com>
Date: Fri, 18 Dec 2026 03:47:33 +0900
X-Gm-Features: Aa3M54qGgHw57EOKSzmBzlYCi5zQRD67XlXHLIVrQinXTiGQMdWMEnQvSpdXb4c
Message-ID: <CAN+CAwNKUPC3XoWc995veExP9Y1diG+k5xrXvj4zzdvZkdJF7A@mail.gmail.com>
Subject: Re: [PATCH 5/6] mm/memory-tiers: mark the access-time mode read
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, Rakie Kim <rakie.kim@sk.com>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Arnd Bergmann <arnd@arndb.de>, Feng Tang <feng.79.tang@gmail.com>, Michal Hocko <mhocko@suse.com>, 
	Wei Xu <weixugc@google.com>, "Aneesh Kumar K.V" <aneesh.kumar@linux.ibm.com>, 
	Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 16196140013
X-Rspam-User:
X-Stat-Signature: qg7p8uto96y51fnego58e861hzsti37b
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797533264-50630
X-HE-Meta: U2FsdGVkX19Ir4k2S1HfHn/5I2woLe3LlWdJYM3lr22idgr4UkkhZEXs00WbudahHZE33AzL7k9sZTp/8CpDZ+U1p+ukWdobqG1L9VPiwmApQxgoKXRZOZJFSAOFUMcyzlfO1Wrfj9PpckM0zlEyCTecy5EbEazKM/+EwzKFS+2jm3xnBqyObnfZVK/nzUhzwOkF29/E1qd8QSlt1uzNIRMkl9PBeXVjSA501NuSHySN2YUx2O8x9SCUNS5wMtKlxmAvcj18wgMab7l/JlxK3TgvJhyU6cjY0vgN5zTIXJVLREmwAsxG1H4aXx49CFBQFR2lii+b9FIjsedbnIhhf7dpD8L1cLd91631osjFUKNxJDXHJovfatMGciNoaVyVuQVye2QYKOa6xhgNfjOVEjwAAi0j/VW7ChJx3N0m9C5xnAAopmEXsm8YUz5uCaEUmkW6NAp9joleOh0/rqnvJ9AhKmhEqaaBEGxkxQaDYLNMcRlLhjuFU9JDYX9ysNEUa11iIWBdpJrKa2qNeGL4Uu0oFuj9u2ILenxMtzd4k/NWWNa6X7jsNWTYMIClg1gK6uEp18+hbVIkBlB/dnIimfMiZvkucRhu2PI77B1DGvmty+n6Q1eeprSmho3TC2XGY1L6JlTNyEK2ljO3hROYiZ+Kum0Dt1vUQdpUnHaTB5JUQucNcIHh2Ps1oVZVso7v2xebDYsAc9TCIt6zqG4BTpafOziQRbvx0WQ/vVrjX9qgWIA9h5vSDJBUdLUgUqqOc3Zy7RoW69tzDSrnBU4/NyIVeja+k3z/6HRsR8XhMoYLQkeqUi7molyrUAUh7z+JChBfEUcwMvV8hm+wBIgV0UMfp/WSUhPQa/xnriDzch5/D6Di0s4kAJG5QQ/UOicIJSwCFYkQLZF0cJluK+t/nQ01H+E9O6ceoOIuVNR+dm6ICupMCLLm1meMn+3diG0SYfBQwsmUfpo36lcR9vj
 L21Qp0nM
 lsVRlJ4al1a0hfJbBUpJlr6xdz6Mtxk1hsSAke403N9CN+VoeFtwjjkrbSgoEDDs3Vv2s3dxAKkaQAmQilUaA6Ty2OA9KcF1QV5R7r9rZ/yatWlM7u48IeP1CPhhrpJ4OMmgFXZq0b5BhsyJ0Smy9Wefgf6YePM1eBqeVR68MdJguc9ykg3LUWf+5D8/g6l+xZUZAxKm+X0udwlOj15q7ra1eiX5rIdZWMjjiTJE8GALY1lKX3J+K66312Zun1IIexU7u2E6xG9C98bXm2eWzs/BDrwkgVhc3mEBgW5RAjKfP5/0goj1zcgGJmrdapuQry2sZzqZv0VYiCzN1Ygwh7A2hPqxDwJkQ5DZT4UrRYO5nPRuJWOwuyKQrWFl+u+aiJQbZJIRM8qlwL+7qKSvwfAXYF3WawL3IeTOG13UcFRuJ8MJZOI5jmLrivAMlbmH8LQC1wofvvoM+MoREB63KOX8QL/R5WRf59G1HgbNVtkaZRK6ffas2iAnFN34PzntYe/QVClTAD0m9Jla7jbgTIrnJyPwjCZpjVkZzchoa+ItzHJuL41OWxckpOT+DFRiqDa1pcoo2rlZwVXQhEhMiz7PugFd5dQ1waqi4G6+0DOtz4lDp6i+nY+Jm2ETOYX8dA778crXD1YZXcrcxzyUzoXgdK/ZEFOi9yauY0aSUIZwT/SMk1oIrFtPMikr0rWL8YMMESBdJfd4zPw48HQuX6uOm+/j8Sh1zTzWUf3u3y4UdJqf3hKo+nGsJRmMT1Gqr2ZUCb48Ejb+mzjCW69K9YyNxO5ZioGh+wSzMzJwLSbQu50Ny7+AFUAiXZQ3muDGhWxstWDreMhdvoXtRCgbyJuCKVT7gu8/3k8K5DiNo28xtW0M=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 1:51=E2=80=AFAM Gregory Price (Meta) <gourry@gourry=
.net> wrote:
>
> On 2026-12-17 05:25 -0800, Joshua Hahn wrote:
> > > Use READ_ONCE() for the mode test and WRITE_ONCE() for the sysctl sto=
re.
> > > The test needs a single mode value, not ordering against another fiel=
d.
> > >
> > > Reported-by: Sashiko <sashiko-bot@kernel.org>
> > > Closes: https://sashiko.dev/bug/linux-1857714f-15f3-4df1-94d1-d4bc147=
052ca
> > > Fixes: 33024536bafd ("memory tiering: hot page selection with hint pa=
ge fault latency")
> > > Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
> >
> > Tested-by: Joshua Hahn <joshua.hahnjy@gmail.com>
> > Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>
> >
> > Not to be all "this isn't caused by your patch but I found
> > another bug"... but  I did run into the same data race in
> > folio_can_map_prot_numa() with the same value changed: 0x3 -> 0x1
> > warning as well. Maybe we can fold that into here as well?
> >
>
> I'll see about adding another patch if i can reproduce, unless you
> already have one?

No plans for me ; -) Please feel free to send a new one if you would like t=
o!

> Thanks!
>
> --
> Gregory Price (Meta) <gourry@gourry.net>

