Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5F55D606A32C
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 16:32:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BOaq+w9u
Received: by kanga.kvack.org (Postfix)
	id B59796B05B3; Mon, 14 Dec 2026 11:32:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B015D6B05B7; Mon, 14 Dec 2026 11:32:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A17756B05B8; Mon, 14 Dec 2026 11:32:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 73A5C6B05B3
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 11:32:33 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id ED8FEA03FD
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:32:32 +0000 (UTC)
X-FDA: 85543131744.25.9118F07
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	by imf22.hostedemail.com (Postfix) with ESMTP id 13A30C0007
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:32:30 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=BOaq+w9u;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf22.hostedemail.com: domain of gserdar734@gmail.com designates 209.85.208.174 as permitted sender) smtp.mailfrom=gserdar734@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797265951;
	b=OJqEsU/9RO7FKHCCQXJmwc+r+Cw7msa5y5/3b3FjC7+2OTU3o0ww4Aqgqr9u0+lWhWOHLD
	hJbS1M5hTUeodL+cTX5ZJxrWZpPkYHCLlVVz3W73oE3I9RZcEoVLCdKc1e8hydquHVyoQC
	09gVppMiz+1YZX9/obf7wW7FTS9xqyM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797265951;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7JXjd6TzuTWEi7+TnmHWzpveOh4UQMA+33DYC1kstjI=;
	b=goSNKjGgrpPfL5roEU9caSNWt1z0Z2nyP3dUr4B2+G0rQY5tOp5P8rpe+A7fmAURZ/glyB
	0o5J/cVZILY7NbGsPOa2BMMXbGvxoMi+ibnBKzUm7cmpf2b9W0p0DU5cPYYRKb7nsr+YBB
	NbEtkRrST6U3LrHdHmaBkvymNjMf2QY=
ARC-Authentication-Results: i=2;
	imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=BOaq+w9u;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf22.hostedemail.com: domain of gserdar734@gmail.com designates 209.85.208.174 as permitted sender) smtp.mailfrom=gserdar734@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3b0081e51c5so32721561fa.0
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:32:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797265949; cv=none;
        d=google.com; s=arc-20260327;
        b=TYgoQTYoWXkpcRD5FOutCXeZfFUMULNIR1jf7jU1jeS1FapaTrGjgV8Tik2bKSGm88
         48cl6bHnop5Rl4R3ahOfWtB18RJNEZcVT4qH2jQEF1xRc+t9IIWaws99C+pqQzKSNSFI
         yPr8rRT8lO8yXBo4XCBWmFieOdTQdW5y5blVgWtozl2yTxat4T83ArVYKZUvLFet/6LZ
         67EJPJn7halRCdAJRf5kY5YsHDueU3sEk2Vp3Mk9ankk43scBOaAGoUfDHD6GGkftE2D
         WThwCtJfuDiymCoY5le8HbAer1J/KYEsWRN8mTPhqoVHCSdlQFpipgz49uVBZEVO3hF4
         x1ag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=7JXjd6TzuTWEi7+TnmHWzpveOh4UQMA+33DYC1kstjI=;
        fh=j4bOajdV0slG2mmkapBowW6Sp1qwH60r1BxM5jGIzNc=;
        b=QCDEph9avZkOPKU7ILWoBwNcCtwOIeOIp0Yeebz5EsXzBemr98JiMIooU8v8tgFVe2
         jZilX6P5+cldVWa02Mhh4RYEXJmPW3XGf+RXblP220w0fDjd98OiVFwVtuvLehPPrpkB
         hs2EWWzGNuVJoTaC2U6hdXM5nyEFqhhAxU26K/VnEWKgr7DcR8Yjbep+Q2wPkIZ+2o/A
         UY8Zuh7aHwJM2W/C06henEH/JUKExGA3FDNse+zcuHGmX/9vkipAwUzHwoF+ck3q0gYf
         rnLrq8VgmbXM6DoD61WB3KRSObVi+LP7ZaB8+4Fi+XTBw2EPB+sTHpZRfwGF5ndkerLq
         4JnA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797265949; x=1797870749; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7JXjd6TzuTWEi7+TnmHWzpveOh4UQMA+33DYC1kstjI=;
        b=BOaq+w9uQfYB3ecm2ONV24GayunBTv/Sd09YF470Fy+7QOq1W0dn0D2gIJoWNzOTfx
         jVYuM+HhQlBvpZ6TlbaFnY3T65rlalZKX4b4WQQkxi39j/Kpn0A7h/UAttlAIFTm6cD+
         Lfny+9bap56I30bGT8gDZFe0Ga3gh4bd1d+8ZTJG12h7MAjNWvVM0Vz3r5ZlbKPQ+v+I
         PkC3q84SerplilZSPtdBGaoIsiOhKQRKcM9I1xxJ0exBW4OThcfKlwGEeL6dvPFFwP0Q
         7BNI2w2Oz2OCYHpEjgok0nEAuDuowG+CCRMsLwX2ANgGSJ9rE1aM5mkClxtjiVfXM3Hk
         4EeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265949; x=1797870749;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7JXjd6TzuTWEi7+TnmHWzpveOh4UQMA+33DYC1kstjI=;
        b=z+/0Bpx3CGQwja6Z7hgaT3YmVNoSM+I2VIVrFgx2RN+H6Mbt2IagVICCZVEetSuDYs
         /zg2Tt4MyC9OkyxXwV4dP7RPbxiwBKTWUF/6/WOA3ISzh9MvOQPQU8hGH9CGqDs0YM0t
         NQnsJhiGFhItqbeg4EcAF8RMLvX2ScvYAHBWXWfUOPurKjom3pEnGDdfbdKWPP4g7sca
         KJrvBHmigeboV75FjSv1P9fXGSy0hnzNEKFjJwk7lAgfked97rPYXvSny8kYfSLK4eFD
         bsUIRAmB5St3a9lsluEOyV2V2VRpX5Ju/SVXqc0ErPLG9fOnSmwFNdgshxllUiawJdBK
         hGaQ==
X-Forwarded-Encrypted: i=1; AL+hErHtEhComC0yNty+QvA1bGWi7YNr1HMFM63jnjlOrW5t6TsDoCPyRxRwtlkYkjz6JfZGX8UDrSdjqA==@kvack.org
X-Gm-Message-State: AB4q+uFW5j00h539W1pRgdzpB1P0q02TgE+C1WdHpJ/8nHvOiJQoz1JQ
	elLkEWoC1n3VH8mx9oU49fCkICCCixME7F5FHdXxc+pIK7JMQCdvZ4sQMhNcIal3TwKSmgtUE5R
	BiPCNNNcZ+KsjI0TzcSUNh0LihdrIvC4=
X-Gm-Gg: AZFdTZdLMrOBz5fdkHd5iTrxN7PB+Z9OkHtmqatP+EY7f0NgABGVuThwlk2spxJUQ2w
	pB2E8s/hGYnc19S75AVf8dF9QGvZ9pm3/TOH3QA03qWzUtqbT96Ih1rVdkNk3Dfo8tl1Zn3xMNy
	mT2fcB+gS0x6jNMM5PougYH2WHYOm1HaIa0Rrp+iUdcaBjNjhWbVUozLMFh0OlA09u9bGTqYVQ5
	aV1agNI7kxjES7w0bUah5JMF33JfNdCJuWXhdtKA+C/zefsd58WSmgNIb03rHTmMnBfQEdKG/u6
	oKm4ZRSG9UcjyqZG2QeYnFBAEzE9pTnV1yoHawt7KEIsoxJU+GQhco3dNZHtQzDpTiwkApuzkIG
	L6bDEmbJX/ufdO/rSyLNWEvzDxXjuCxipVr3Mpg==
X-Received: by 2002:a2e:b8c2:0:b0:3ae:7ef0:6b69 with SMTP id
 38308e7fff4ca-3b4c1f93dbdmr17829551fa.12.1797265949215; Mon, 14 Dec 2026
 08:32:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214151843.292318-1-gserdar734@gmail.com> <CAE6xtyq69mg_uO+Q5e56VCLFbJSyu4nD+m6vKdGm+ZdAw969gA@mail.gmail.com>
 <9680bb72-5d75-412b-bbe9-0d54f5db8b2a@kernel.org>
In-Reply-To: <9680bb72-5d75-412b-bbe9-0d54f5db8b2a@kernel.org>
From: Serdar Gultekin <gserdar734@gmail.com>
Date: Mon, 14 Dec 2026 19:32:17 +0300
X-Gm-Features: Aa3M54p9W5thSO0r6XC-AvYOZfmCSrwSQO38t2cNQfEKQN8zJaQ4LQShe__B9vc
Message-ID: <CAE6xtyp114eT3CkyYWDYin33jrqB+gpc7qQ0ouo5PVrDJrK8Xg@mail.gmail.com>
Subject: Re: [RFC PATCH] mm/huge_memory: skip huge leaf check at unchanged VMA start
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: akpm@linux-foundation.org, linux-mm@kvack.org, Zi Yan <ziy@nvidia.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>
Content-Type: multipart/alternative; boundary="000000000000784f4806629a967e"
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 13A30C0007
X-Rspam-User:
X-Stat-Signature: 6dhjqhx876emkgqywrqjzjkyfaxh6som
X-Spam-Status: No, score=1.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797265950-258425
X-HE-Meta: U2FsdGVkX19BLfVBKdXKMZTA6ZU+2ejjxfLNfvhPlPdOQIWgrwlA41ff3pBPIh8ub1vR40NOl/I/MQ72nKIWbdxWAFCWXLZtH83EdL0fCev1L7cTjxl6gf0umt+pD3tTC/Q72cPbnUC43W33iUIyksaMFczxztm70Cfl2iwagUubBxLKEXz4BI4LJ1YqmRRt9PqGnAoTOwgbHlBwg0FNgIi21L26MDA66KhcFss8ioM+0WBXhhqcE07UxjM5Ec/rvEYmsVJ8HEaFqozur6TUu7WWhdRKeksf4+89i3+/X5IvaEy76c384nJzDtbX0YkJ1LIU5Y7eTyAGExMiScIdqVfWzRgAEc6PXIr8bGTyXn6NEv678SqGOO3AJS+p+Mn2RnON3sRnn7cjnXbBXVzr+bZcTXiF2EpioqFHRUQaPa3mix3vcHmrBcG8e2+U6D7AnYLNK00N+O5PPdsS8SYl0YfpvYP/6DERyAjEgRuJpOSRVBA8kIhbsOnno6sxvqABvhPcbRWYHBnT4GC17I82TZNMal8Xml9eJPvV3NFujgIQqmPwwtjXNZwcyPWmLt/cCVBD8jEwK81NOAZ1KZK4PSOGQ/UuJLhZCfN3BQun7/XkJcfcRBgNIuzeuEjulMbNgN7+1VkWhxbOXXGc6oSAcDP6zUGfzOkcml3it+RMe6DAGYdR7fOm1kxkJk4TDs5GaIi9eEynZzLESIlDAd4ewOqbRW9dV65jREfJJ0WM8NcHSQzH1SWfsqb4CgZrh5YR8jBX3n6z4uTInPVTAklZ/2Ma00DEkaFES9NJRrs6uQmXspTsDpgsRHi5PFIY9fcroT1xUSn/iXqF50uNnSQfe8cAzdP5CRWLBbKpcJRxmtIttRWiEN4vUkU2ABAnTqghTXi6PaeOG3xwi/eyvzGJe63wMFOevAEtxM2RSHjEY3ffru6VUSVDokQDOHfRh+hea/EuLKoMg0rq+pJVqxl
 O5t0VHLY
 jN/YW7oqaGH0oKvclFaw86RCPkCbbbcGfWA59oRMIHJjGW7VahEl9IcEzEs4Z7VJC5g65+3kHyNh4Lq9ZHg1QV7qMlE8ocmfY3kZQwd2ILen+pnqpXJUSA9pYLM3H2EjdgACF3JuPzXRHtf6IOsLI9VMUc/hOhPEo8Z0tyWTPOrN2pMfVa8H5Ed3xv1o2Vr0XWi1chrqIClqKzQiXAcNzYSSLtHPswV2w5Q6XGk/X3jGIFNFELJzGd7/8Mkl65yVHMuIagM6e0NBm3WgvetELrHy0TczD322MrEBj33Xxy02sD8cwuXARvzBXY4MG3+lzWfoaPDEvMHw0sL90hGb9HGJ7iEpVzuTumuZVwOBDMP+wAMOSmo/aHKsmg043oZsWLz8Fpku/r60tOGzuls9ukugzBCwhwK9E6GIMzZHZMXjSfhIL260A4IktocPE+1Oxgv51H/1ggw33Nh9691HB4saiks/tFvzr92c/qOpX+8q/2w7stdJOtAo68qIWuJzyf0tJSt1rqyQwWSC7DSKUrvlZbvVuMIew5IPuyGeNZGbls/0mv9gVOgm9D++PAamMwlz8h1jrHDaAErcfP55l/oLTb53YUUGBzAzSa+nXbkpjlsfDA6l0pSZ9JwtaBeH5VtO9PmjMyUXnDfpUc45cozH24XG0JS2N98ff3usCL/gl0lTW1reWSmnKTxTMqJG2Uabj0D7fj8+W/VNMlVeWMNEmgSZkKW6iiTFlI0QKEduXmQAdMzuHccYxZSJvvx4ug3WhAVIDfnya1Fyn/UiYVVSQuBIiqxYZEEVn
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Level: *
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000784f4806629a967e
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks for the clarification, David! I'll keep that in mind and focus on
more substantial fixes for future contributions.


David Hildenbrand (Arm) <david@kernel.org>, 14 Ara 2026 Pzt, 19:29
tarihinde =C5=9Funu yazd=C4=B1:

> On 12/14/26 16:21, Serdar Gultekin wrote:
> > Please consider this RFC withdrawn. The benchmark results don=E2=80=99t
> establish a
> > repeatable performance improvement. Thanks for your time.
>
> Just FYI, we currently have our hands full with fixes and will prioritize
> some
> features+cleanups that we had to de-prioritize because of the fixes.
>
> So there is not really capacity for micro-optimizations on the
> reviewer+maintainer side. Especially if they are shaky :)
>
> --
> Cheers,
>
> David
>

--000000000000784f4806629a967e
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><p><span>Thanks for the clarification, David! I&#39;ll kee=
p that in mind and focus on more substantial fixes for future contributions=
.</span></p><br></div><br><div class=3D"gmail_quote gmail_quote_container">=
<div dir=3D"ltr" class=3D"gmail_attr">David Hildenbrand (Arm) &lt;<a href=
=3D"mailto:david@kernel.org">david@kernel.org</a>&gt;, 14 Ara 2026 Pzt, 19:=
29 tarihinde =C5=9Funu yazd=C4=B1:<br></div><blockquote class=3D"gmail_quot=
e" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204)=
;padding-left:1ex">On 12/14/26 16:21, Serdar Gultekin wrote:<br>
&gt; Please consider this RFC withdrawn. The benchmark results don=E2=80=99=
t establish a<br>
&gt; repeatable performance improvement. Thanks for your time.<br>
<br>
Just FYI, we currently have our hands full with fixes and will prioritize s=
ome<br>
features+cleanups that we had to de-prioritize because of the fixes.<br>
<br>
So there is not really capacity for micro-optimizations on the<br>
reviewer+maintainer side. Especially if they are shaky :)<br>
<br>
-- <br>
Cheers,<br>
<br>
David<br>
</blockquote></div>

--000000000000784f4806629a967e--

