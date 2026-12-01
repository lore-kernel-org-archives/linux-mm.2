Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 03724606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 04:20:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KNcuE/zX
Received: by kanga.kvack.org (Postfix)
	id D337A6B00EF; Mon, 30 Nov 2026 23:20:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CE3ED6B05B1; Mon, 30 Nov 2026 23:20:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BD2596B05B2; Mon, 30 Nov 2026 23:20:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 98E2E6B00EF
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 23:20:41 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id EC224120D5B
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:20:40 +0000 (UTC)
X-FDA: 85494113040.23.49BE83A
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	by imf04.hostedemail.com (Postfix) with ESMTP id 114B640006
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:20:38 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="KNcuE/zX";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf04.hostedemail.com: domain of yusq77@gmail.com designates 209.85.215.169 as permitted sender) smtp.mailfrom=yusq77@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796098839;
	b=1ss2DfccLg1BvvUZFlweaLQK9giYtXvvQCn0OatmufnsrUn8LcZDril+ew+VMIN6ihayBy
	NQSZprI7gC3dJhjI5+DIoAuOUFtQMY+YXcaj6WoKrrNmXlg739tSyf4Le145V/Y2Lrhgbg
	LAVV+g1CojOPO/vy9Qa8CM9DG+VVxmE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796098839;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hr8cTfLygk3nk5GcqkFHo9PcEZxTHsUQu48EXPWypYI=;
	b=ODk25qvmg9oQa7icu6y0BKobTDxOWJvn3Ynl9eUA66Q8rwvmdxTu2Tlb/I/L8KL/SBY/dJ
	5DZ/7eAbz+FTQ6PTEUSXbThm7B7jgWJv2qyHvNu6WVXQ9xkBnGZF9aD1V9sENyS81EAzq6
	KeX8rXlfir3mcoFWWBG8GKyr9F6ylL8=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="KNcuE/zX";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf04.hostedemail.com: domain of yusq77@gmail.com designates 209.85.215.169 as permitted sender) smtp.mailfrom=yusq77@gmail.com
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cde827b7b95so3955769a12.0
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 20:20:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796098838; x=1796703638; darn=kvack.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hr8cTfLygk3nk5GcqkFHo9PcEZxTHsUQu48EXPWypYI=;
        b=KNcuE/zXw9E8cZJAWaHm+KToAzzEuP8c/h1QeSvdW5Ookgqa+oUusDD+Me2mpB6Dvk
         ATFahYEGzg3SO5GQV0Djx58eL19PVYCWfyRDvDS/XcF1ZAtJ4gcqy8K+fd92qG01obpf
         zEl/pznCnXfhb54AQnjiFQx64ZA/7oQooWJKiVOtutTM1ozwbh9h9ugZ9orh/EVt569s
         CSlEjxZyd8EctfsAFclBiMjCeumzmErQvuPUCMv34V3w4q0pSFO2CpEjuU/X2bvYgp3K
         E4Ivw6YePvMfA954s3drIyVWus9OAo3nav6pQJZywgT4GRWYnaNf0yIbXWyVoHTXD5Qw
         FlEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796098838; x=1796703638;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hr8cTfLygk3nk5GcqkFHo9PcEZxTHsUQu48EXPWypYI=;
        b=MeCzAZw+k2EB1YXTblKuHvzNBjnBgeipF+DeSflSwbPcqIcl9xJ+B5pWAucTz7sVPZ
         nr5PGwcQo/dFO0TMvwXQXIKzDOb/+yTLjNc4YrASuFz7z/z4r2A8wDst3FDxCS4c6np2
         k5vm3F9yPKE9zUYfHXvL1GXPGloQsiYBBd4o97lhWrWtDcxAT655DGo//VmQ5c1tSfEW
         hwfVYjWNZOPLSY1rvx74hs3WV3n09e7G97yzkLtaZJ11p74HxALu+bPhE9ZWgx7BkJQx
         LVx2n5M+TiB6M67of21j1nYsVGUeYoQEQF79Q1Vm9OPOzFO55/G9g41eljz5Dt9iHA6o
         bjGw==
X-Forwarded-Encrypted: i=1; AL+hErEgbA1+yiXwZ8avTfMkFItPTJjN2GxPr9EVizYs0QGLpP8bJ3PxJcmgtuZEI7eA0zX3FRV91PMM7Q==@kvack.org
X-Gm-Message-State: APuU4Z/XLWyNMm7la2aQgQSRw6UI1InjJZdITm9IYcM1nnWdRE68S6ak
	uJ7UN730Wt4LxR2AEIE2rvBPx1bidQCh4RCaL4DMwBw1k0H/01UO9t65
X-Gm-Gg: AZFdTZcXgiSsiieVYVab4ZQrblz+wLqz3GqBThyyG3C1UNM/gfEVk0cT2z0s/M9zswG
	7b4UY2+3GhomvbUufjoRyaPOo3EOUXuJgwrxWtJu+L2uYtqXukdy1Oaa0remJxv0M9DjgexE6Df
	Uqv8Jdi6jSJ+1VsfZyFpetYOaIoHH4Z5+Q6zPOZg/ZqXU7zNAjPMaQT3TB6Us5K7mLNqIHa2dM3
	rQLNqArAkySn9pXskr6UU/wqL/6be9dLoWZRyt7EKrqE0Yd7vTILntD5nrwFuSf2KEVVIocHDe6
	qmsLFExt4C7qRIsxfF1nQkUbz58s/5g8mRULFVmViDn9YcE5jsKcxEgrV3v1LUDXroFvVEjpMi+
	AyGJvrvKD9cW3MyMV+wETaJNgE0l0nii84Wa60nifFoyiZWWd2y/LZ3l+MlFkYEjBTFn3rvKPuz
	5zyLcMM8dpsttSea/mnSpicv9GHLH0mjv+6rpDBo2+RlvO1J8gyKaOMo1M+E/Kz5WpTXdO2w70e
	Y84JgBhteEtGYzDnWCzspOwWJt1IuCkadkMpXgY2MOBSZQR5HzYK1L5n2uur1m3XlNHdD505q/M
	X2Zb/j/eWBpAP11yw7Ex7sWgChUTBF61kqHvHg==
X-Received: by 2002:a17:90b:2ecb:b0:3b0:accf:5c66 with SMTP id 98e67ed59e1d1-3b41c989fecmr32414075a91.49.1796098837683;
        Mon, 30 Nov 2026 20:20:37 -0800 (PST)
Received: from ysq-QiTianM428-A376 ([111.201.215.191])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40578dca0sm58711082a91.2.2026.11.30.20.20.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:20:37 -0800 (PST)
From: Franklin-Qi <yusq77@gmail.com>
To: Vlastimil Babka <vbabka@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	rust-for-linux@vger.kernel.org,
	linux-mm@kvack.org,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Harry Yoo <harry@kernel.org>,
	Georgios Androutsopoulos <georgeandrout13@gmail.com>,
	Vitaly Wool <vitaly.wool@konsulko.se>,
	stable@vger.kernel.org,
	Franklin-Qi <yusq77@gmail.com>
Subject: Re: [PATCH] rust: alloc: reject offline NUMA nodes in allocator
Date: Tue,  1 Dec 2026 12:20:13 +0800
Message-ID: <20261201042013.107172-1-yusq77@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <73c18685-8115-4ee5-876d-a276902488aa@kernel.org>
References: <20261120021633.12274-1-yusq77@gmail.com>
 <73c18685-8115-4ee5-876d-a276902488aa@kernel.org>
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: 6ieu9z1op8kqa8zegznf6wjg1i591aq1
X-Rspamd-Queue-Id: 114B640006
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796098838-674742
X-HE-Meta: U2FsdGVkX1+pjpRuK1v+m5K/cpC+JJitiiQxAoNI4eeUvugCZPmaQmfxJP4ANTJduuAPsYQYGYdEgzS+Pzf9Uh02fNDfFm7Ey9qbkKAzGwsKuJpFpjkJH19ozPBVxwM2vQ6vfiPgbqsfA7sgqGsQp8EOIy/epYgWHiD6G9MUubiU5IBDd8NfXG1SxKSn19NsjGbOCaEeRVeEdBvUFTkhW/mds0qjMfBdANDKxNTd4JUWe9wT3tTaSVmwZCAUWYRww7HcxOmjhkroyqZV4ZQjLC6TkpESqM88ig8LSjUe+snABuE49XVw5vDdD/EK7qfHyRUC3TDMIVMOBto70caBA8LcNiVMeIA0Aks/bC/v+MRI1Z/O3tsWyYbvojnJmYLHHpc8NLdj7dW6ydSlftjc31K4L+s76VMVzlCm/tSgRc1aRatxnujCJK06Wt1+qO4EUWoNWib+x0xYLQpbalfcknDh0gMaTvS2pzoO61FM0eEh9snASkp7tXStKVErYJrsYu754qDzvXTYIjgo4G9FbygBMO8q40b4CNiC6f7kzff7KrYJ5XqnMbZFOX4DMlGC7KfCqv7kZ1U6LyKCNKgomVhTt8Lg6vRHzPqSmsCsGaBdqO2CVjj54SvcizDiOmJ9dxtDZEP2O4XjIw5p13nOCj+RrMwzAWo2p8awp/27MypYN04IPdab5KAc5wWyuKeK1vf/gQ8NJf8FBJSZcYUbfT8t/sDmpYdpnPsXt4rEq/VVhCD8BH0lk3KaWIJbziRCofF54u/08wdtPxeRDvFiMtMKYd/t0Nb+vqFZztNdxH8F6OaHHe+FYt7rakVMZCxs1WbpCG8JSbjV7bdrxrG8KfuW89HGGNRpVIF0mPUv30cSqBl33t8euJdva0o26YVFZVSmr/1YgF+jUvtucIn7klr2WACktJNsGtWIkwxh8/LHzOGoEL+nR6fgdpRHz4ar7kWpLzz+stWC/bFBFMg
 bHDLrChK
 E7gSAyCwQGiCOYbrwiscr2WzYRJCTGXdVEpuvyMK65TOFeaWMv8l/Tmd0Ufnq3LjfmYruIElQhivniHtooI73LQRgZp7l4FT0zC0tC0CoGZyQzLw/gL4MI4dMklsh2EgKjr6v1u3YBbzUS/vJKWrWAjoIjm6X1OPp+B6RONUVX5/VLzzfgV1G/dgvpet+g1SZgZJjhV/9aLL5Gt1neRhrBOTSj18GX2dIDpTqOIjOFOciGXzCzplxU2qLpMLFg3bBbzej5OKN4VsQnGVDVdX78X8IxhVFqQLIySnC5+G+QWk9WFWGd1cSSJZ7cUjCw8bH1+gvHsoEy/vCLB5CgkV/Jf9fGaxHXlr281N43jBM5wHzNEtYRVG0CfSQQ8iXJy7iZJGVhBpCnjQudZFJ69GQigdZTbKjqHrtRRi29MKqYXJPzrrJ9m5lW/4D5gYIs1ETzFZ0X49UpPYH/dxYFbkP3Cnhae2KezcoQ9I+QYo/3q0NphGA9hoIDtg69RDmVq7GeADyuIk0lFRtkOEyNPGUrs7qu8QQykAjcRhyRf1Nd6RXWKBO6giIwwGwMC5D1n8xKLx8caaSOe+4bSZ8QgxKGyecd+/kBg3dkx6Hpw7IyEPpKFMVSkpvbg9fxA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/20/26 10:47, Vlastimil Babka (SUSE) wrote:=0D
> IIRC we however don't remove node data on offline, so the NULL dereferenc=
e=0D
> won't happen?=0D
=0D
You're right -- offlining does not free NODE_DATA, so the v1 commit message=
=0D
was wrong about that causal link.=0D
=0D
The GPF comes from never-possible node ids that are still < MAX_NUMNODES:=0D
NumaNode::new() accepts them, but free_area_init() only initializes NODE_DA=
TA=0D
for possible nodes, so NODE_DATA(nid) stays NULL. I hit that with=0D
possible/online =3D {0} and nid =3D 2 under KASAN.=0D
=0D
I'll keep the node_online() check (never-possible nodes are never online, a=
nd=0D
it also matches warn_if_node_offline() for offline nodes) and send a v2 tha=
t=0D
fixes the commit message and comments.=0D
=0D
Thanks,=0D
Franklin-Qi=0D

