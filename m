Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D4FB4606BB4A
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 18:03:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gBVdNxqW
Received: by kanga.kvack.org (Postfix)
	id EC4C66B05B1; Fri,  4 Dec 2026 13:03:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E4E496B05B2; Fri,  4 Dec 2026 13:03:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D649D6B05B6; Fri,  4 Dec 2026 13:03:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B6C8D6B05B1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 13:03:23 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 4AE761A0327
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 18:03:23 +0000 (UTC)
X-FDA: 85507072686.26.1E094A7
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id 86B492000D
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 18:03:21 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gBVdNxqW;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796407401;
	b=QeiPj/qK6vmYcaF/T3nd2jsK8zOQIfhWwsplR0gkYLH2yDLPb9i2LIn4JeHz5rwivkyFOq
	/Ktem+X5moP+LqP8CIFyFZxAZRwP/8ndPdxLVO5oa4HzOfyNEMr+YrrqHJrO4fEAhDJ05i
	0OP2j2fngiBP4Td7gs2bYfJQmDubvBU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796407401;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Xc/S8hpuYbwC+5B2KoW/2rxrk/TEGAmwm6M94m+mbb4=;
	b=S0h+3t+WahuAnOGa/q9M0TccgYWq9MUYtDoydWWfFmP3BVE11YE+xgqBiNmKnxLuU0HTXy
	Bgz49kgi9L/7LotUfjNYL3Ekod7GKZAFrMlDBay4XAjFRP6bxEuAwa0L4WOj6GyhsevRIZ
	nu9n/sSGdTvwfnWc1V+ZiWo4HpZOpIc=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gBVdNxqW;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4B8D062F16;
	Fri,  4 Dec 2026 18:03:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF65B1F0093B;
	Fri,  4 Dec 2026 18:03:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796407399;
	bh=Xc/S8hpuYbwC+5B2KoW/2rxrk/TEGAmwm6M94m+mbb4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=gBVdNxqWZeAWgWmubh0/QAqeJf+chJSXJ+Nyruc7hozMufB8uwHXRmDgO5sCg8Ref
	 pO/yHSNx+3qEYUWzDpQrCKicvarlG+WlE+l+b2TywxC0q5pjTozqHuTVZxBGktVoAz
	 E+5z49gxwyj/oKwpqB3zuwq2Ki/CXATzhrP2mSmq4jjK4/WVkmdmV8eOkr7RbppDpY
	 AQdJqrMiwxoFKCPx+P2GlBdIDJW/2SHd/T3dJquNvWIBtyKVt/4IHN4U4R8L+3tAs+
	 iLRQ+R7YPAWReQVn1wQ66zQ8tKoOhNa/gtBMvA9bzZ+++KerTj26IPQzwMdKGoTXdn
	 vyVca34r/CJAA==
Message-ID: <sashiko-outbox-250362@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/shmem: bypass swap readahead for zswap
Reply-To: sashiko-reviews@lists.linux.dev
To: "Usama Arif" <usama.arif@linux.dev>, "Andrew Morton" <akpm@linux-foundation.org>, hughd@google.com, david@kernel.org, baolin.wang@linux.alibaba.com, hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, chengming.zhou@linux.dev, chrisl@kernel.org, kasong@tencent.com, baohua@kernel.org, shikemeng@huaweicloud.com, baoquan.he@linux.dev, youngjun.park@lge.com, alex@ghiti.fr, linux-mm@kvack.org, riel@surriel.com, shakeel.butt@linux.dev, kernel-team@meta.com, rkeilty@meta.com, atish.patra@linux.dev, dgreid@meta.com
In-Reply-To: <20261203180253.2129141-1-usama.arif@linux.dev>
References: <20261203180253.2129141-1-usama.arif@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 18:03:18 +0000
X-Stat-Signature: o38tkmqjcoy7sbf67etemqfs5xctho3f
X-Rspam-User:
X-Rspamd-Queue-Id: 86B492000D
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-6.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796407401-454528
X-HE-Meta: U2FsdGVkX18JoCgLfo9cIvQ08S18qCJwfHimQYengaW5OjPuNCOxZm/C+Kg2/7f6kpzV6Wf2i9fnBAyCZCqKNVISEFFg758sak0My7L8xKUP7iw37vTF5jyQC0zT+BGwAEG2jA0bhkyiA8IZhX3Py4fe7cDv2oswBi0cwpkCTYcgpGNMnQVI3e6y3z881LGU0RG/jVu5sdjjWS6QyJ1NqjV2XwVYgkz4QMacth/cqe+USlE9/QiNEN/hL8jwC61/LQcnO5vl9eSk0jNvZ5ayukqRuGFc54DmjQLAeheQwd4NlOtmYQYJ+lZmKH4Xe9fW2XCvNyhfOYtnN+HTCTHUqY9cJPsftxhCKQG/f/f3E2QXTvJXnVModLQ3gzxWfisZ0C/gxGDm8qJ+GB6c1eG4HuIaO0lSbyOh0/RH0hGoT5HNG3Uj0z6M7dGGf1gGjFA6HadTwSYaRbHd3v1Uiinhts1eqmw37ir3MSsaO8pw89XVQfRBpp2AHzmndB5nl5x4iayCsSL4OVjnCZCBL7mV5T3E2nDYByKk9ExTmzqTKXln1ddz74TjcrshQkilOh6AVbvp2yFTQuuvsKMhBfRXFwpSBAdKtEySIKztWKcir8S4FvvJYkwRNxyH5fusb3Zf43X+FcPfuq2n4zDguooHimgtuZB2GoFSejYTcGK2s/OkOEdw6WPvtDSZS4GjRtcrUh6GXbPQCWqUgNqzqNJ2yKAdt3VnmAUrz7BlZaFL7DLl5qzwkn2flkPkqy4RL836QPPuBNshvY5L7lCvV3Ub9N8Glm4Ylrf+BuRSQO4PH8Rh+5m6IOS8kP/XF6X2LnEipD0wMr0tIUuLa/3ZCK/jbEAuwitkywUUKPrlPQSdE9Ea9N5KaDXfsIhHCqd0yPmwl9XKhU6VDlvNpKD+WALbVd6ApflcIRMpJCiRwNJ0We0qk5vdAT5miSMIHILaS4xOaGvqfkPFOH6NTyL5G98
 cLZc+JBp
 dI5pw0hhEEpfJj1BJAkTpcyUnfi/cvF0mTFejId+o0TYn8aOJfwoGxa2CpIkQNRCGbmg6EWK7BIA7ATgg4TJiaDsLT57jb8q9TxJ21N+tLzluYsZUonxyZY3tNpNG0CN7SOG6m7uDIpGtfFQVCgLwBxoFO2a8dvc1VPqEXKJUkt8A4DbvHGTqP5IYrezo/PVMOkF6JLtukzvFo+oL3vG/3b3eB1o9luwl5bc7jfoL5D/7+B8zC4Yamo8Ee3lHszoGCYiDBqt9hgoGNPBf/5nOVIMhdAH93It5t1gSRYc90uKwOzd+7kqUN128Uj7ekNEQafS7t+jbyYR0BhOAudGJOSmHi3Saq2Op6GrqB9GCZn3E3L27Bh29QoO+CDcBeOO2s6ibFFIrsv2TX39excXx6TKSmdM1RcOFNBPhm6IZn/4CmP3pBfZjIMrMGIwyPgnNcOZVbZseCHxE4B8s513hk1YhFUT+mJoGeh3UVm6dYSydtIaNcJ84dx1I5sPLK3PFOlCUsaqjGWnKeliqyy6OjbKIYc3zVZDbgKbcEmIFcLE/SJbgvND5UOjp34xeH+Wzwa7fGM7LO9azbtCoW5nhbVSGWF8tpkz0XNFZksHQhDxl0KIxg8sCXx+5F1LFxxLwxmOm/0mFF4sKV224MRRC6GCf9g85pUNj28Xjl3vtQKmo8Ly/JrHGUZ6c84eWGliLPq7aZYEbf9E32pi3yQbOPtGMSD4q866hm8hpQNwM94CHdI1QrBOP/Vi+4ke2BkDpgQw8O9puApmbz6NaGjOXWYRAC3wXJMBilLUv
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/shmem: commit message cites unresolvable commit SHA
  7ed825f0f766
--

commit f2cb4c41748a7e427f2863efcefe5838c77ae7e0
Author: Usama Arif <usama.arif@linux.dev>

mm/shmem: bypass swap readahead for zswap

This commit updates shmem_swapin_folio() to use swap_entry_synchronous() so
that zswap entries bypass swap readahead just like synchronous swap devices.

> Commit 7ed825f0f766 ("mm: bypass swap readahead for zswap") made

[Severity: Low]
Should this cite c5e8d8c2f4f2 ("mm: bypass swap readahead for zswap")
instead?  The quoted commit hash does not exist in this tree, leaving a
broken reference in git history.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203180253.2129=
141-1-usama.arif@linux.dev?part=3D1

