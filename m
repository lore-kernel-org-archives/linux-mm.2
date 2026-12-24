Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 56AE1606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 10:38:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IJj9iNyN
Received: by kanga.kvack.org (Postfix)
	id 3904F6B00EF; Thu, 24 Dec 2026 05:38:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 342456B05B0; Thu, 24 Dec 2026 05:38:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 258AC6B05B2; Thu, 24 Dec 2026 05:38:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 29B2A6B00EF
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 05:38:36 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 7B6121A0B2B
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 10:38:35 +0000 (UTC)
X-FDA: 85578527790.04.FE96146
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf06.hostedemail.com (Postfix) with ESMTP id 91CBF180005
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 10:38:33 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IJj9iNyN;
	spf=pass (imf06.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798108713;
	b=YpXtODx2i0yXGcQFfIufggs6qfRIf1MX3GxXJXpU6cKgem9kotFfIk7Uu7R0Ycm5O/38Is
	9i4SmOq9hScvHeEyLzFOFZHrbOoAbaizSYxsAJmuRATekX/T5vknhaIjTA0E0Rfd0XPdgG
	ldrFeO+LnXzPlUUG95W15rl6HGWx3J8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798108713;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ApMbUWvt1rN0vO3cYZK0ldG9N5mOVIe404agMnrkWc0=;
	b=XKaUxf9XVC0T5G0OjZsRxeuU7bpGCDN/TnzCs3oilg72ObnnvWwA+fnA89mzHGtDtwa0WB
	4AeZ1Sp3Pi6zGKGMfmQ7SBCP9RJw8hC77e8c3lJM/75dTuft4m+euzn3lclj/04mofGrDC
	ONVxvIF2DpvIj+Tyjiqzf0LFMhah54I=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IJj9iNyN;
	spf=pass (imf06.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 632F8618E9
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 10:38:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 172351F008B4
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 10:38:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798108712;
	bh=ApMbUWvt1rN0vO3cYZK0ldG9N5mOVIe404agMnrkWc0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=IJj9iNyNqLNP7fQdgITqRTdNtVLMcyc1Bwvhkpmebtakytg4QUzhgD9e2kvy91qJf
	 bTkqVPzDqJZwyvHi9LlC2XeFrUlAnRvxbMywNS6w/bJqe69D5cEovFh3Bxd250s5Hx
	 gBnxAjEKBN7oDj/82mYG9aaoXsuulv4EfsfcO7tirYOcWug5e6Jomazf6yd34dO2Er
	 2jE2r56hG0LJF03UplbBQKKS0TkfBVuEs825Z+pHspdLqoFRdXD4nhuQyJrGTS9NkO
	 RVCM16vXKtvuvc9Fm3F2DEN2cEtr11m3lCBjKyw5JSK5Hm7jCiwlHTqBMMyQlER2mk
	 xGWAaxLcomTlw==
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-9545d18b1bdso288585485a.0
        for <linux-mm@kvack.org>; Thu, 24 Dec 2026 02:38:32 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF8GeqXNFfXjWLNG/MN/WsQI1ThguLYwlJEM5SRi+y0A8Duj+aloWz2zPGziphZikMFzD+UWo2sOQ==@kvack.org
X-Gm-Message-State: AB4q+uHN4qZQYxYf9e4xteXGjDJb6o6n0ZSRoHmmCyBKatL5R3yCeRD/
	PYAozjbMEh4R+GUKjCgnwG//Fj+yDL/tm94wsMdk36TaYZHeZwSERnI7STwFz+5jiCX9Aqpb7rm
	IhrE8clCUmqIm8qbwF9GSeTqUm2Sx1Jw=
X-Received: by 2002:a05:620a:1a23:b0:94c:6de2:7822 with SMTP id
 af79cd13be357-9562b07d856mr1658248085a.46.1798108711309; Thu, 24 Dec 2026
 02:38:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261224082902.65005-1-hui.zhu@linux.dev> <CAGsJ_4yfg2pZUPOgrjdfJ2euJAd=5wqFvJZ=vXcY2b92CvvSfQ@mail.gmail.com>
In-Reply-To: <CAGsJ_4yfg2pZUPOgrjdfJ2euJAd=5wqFvJZ=vXcY2b92CvvSfQ@mail.gmail.com>
From: Barry Song <baohua@kernel.org>
Date: Thu, 24 Dec 2026 18:38:19 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4xCiMg52nw46GabVrjxBsTUP4T92VqEveKWnfvR=YH_EA@mail.gmail.com>
X-Gm-Features: Aa3M54oJHwxg4ApkkFWHju-1W69N1XKFy6cSaERVlUK4NzOJItA8LXABSd6VtN4
Message-ID: <CAGsJ_4xCiMg52nw46GabVrjxBsTUP4T92VqEveKWnfvR=YH_EA@mail.gmail.com>
Subject: Re: [PATCH] mm: vmscan: hardcode MIN_LRU_BATCH in evict_folio_lists()
To: Hui Zhu <hui.zhu@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, Kairui Song <kasong@tencent.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Koichiro Den <koichiro.den@canonical.com>, 
	Yuanchu Xie <yuanchu@google.com>, linux-mm@kvack.org, Hui Zhu <zhuhui@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 91CBF180005
X-Rspam-User:
X-Stat-Signature: 1cmd37x9x3y1gts9mpg3dunfa4o7q9rm
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798108713-559386
X-HE-Meta: U2FsdGVkX1/9XUiFSd7DbKYRbasjciDJA6xYQhJZoRu5sxwsyq7Z5uFzH69/VQSbmPCp+aa0rIol5AKCyssNsfT9uF66+npr9eckBHi4D+AH091GXU/Ys0kP+Y0tzCj/ThpzhrT1OisoxtzuGqGPxJ2FZTr6dnTC/suugrX5akjTbx+//pvy0fqKXuNK/xA0cvIXZebnIALpaDblrUvpEmgh1qALM4Yn/ulnlSrL7Iycl7CtrldYv/186hgKsWHjz7VI59hM4+XXxFWm5sUwqMnDv5t4PhBQ2q1wi+6CZjsV2GgQjo1lXpIFlEGpS8ejUZP0xpgtiPkRohv76tII2WtGLeVXYPwXVWKGsRg6lkEzaUxaxw7k9tQrDI0dzv8GPQDk8Ox10wHAydpvopKoH53kkVcfmr+x8RhdJC9L5kF/YgAx8QMADesFMYcxOWUSjTodbiy/9ZxtpydFWqqr11PtBUnU5tLXHUTcVUkRSNpW0wfkKJZlnrDwfLRj6YdsUgS4gFFDR/3gQvIF2JOUZqLRqFqNXpJ9H8Db864/TSb5BICt/NjTlHpBAxBye/czQBDzNPu2m9ecS9X5c2T8NA3KOIiMWPRi/Ozd8AFo084HZA+256CEeOyKA/k5zQUuZXtarGyUhHlRV1QAeqB4SUr4MzJre2o0g2j8PxdEft6n27vx2jKpm/001QFPk5ZaDXc/UA5gX9NlK/Irzh3ExNmCeyCJ+Ua1aj8dC+foRVHEY7IIDQm+RZ3/Y9ZAmHarvFHyRg4ttKjagDbZN5Gt6SbFky19uZtEcTeqgH9Z1dWOYiFAaTzty6Wzlpd1omxYGtodUAaCSlC7uW5NT1EbBzszPKYIJvbDpT5wxs9zKdqUp822utzOg5JU6qvAy6QNIQQYNwoIuOilywlMpmT1fVXsGyp8q68dkNh9et3ZJemEH87Hs5KigDbOB/qO2Syb20O0gYOL+EOV28kFjaz
 NkVP/qhD
 sb2v0Ptt67SDQX33+UOy7bVuVjT2b3gev8CcG6z7ELIG9tfbN96bD8gIkH5SWOqn1PH908JnOfpJb1A8/4z+iVJWQyxrou/2POuEQ0lYIVbFj+BhvFR4uxRYO4fPOnlvaQ/KriK8KUMZ5y3eYuSenJd1TRXgD5jFa6kFQVXbRoJz3Ur9RoqtJbndi998x0uXBlhwbnMBYh5zNLV8pc1Bt8vUkDoPJbBJOMzZsi/dI6duPPH6rPx+dgzrd6piQ4hnEAtvN3O5fpPecOSdMcnc5CjNxCwmVzbrZbwWt9B3QedOaAG2mpBc2+vTnWwg1qFJLCZqCTBdCFPB86z65EDwhowcjQLcCcs5RgIC1f0YEv5LTT6qcix/eu8ZE4WKCRavnYk4Mopd6EAZTMOByxd6pnF9wulgNNm8VLQ0oHHS9NMpLYSsXp0VYAEAxx2tXqbOVuxVFuP59ZyrsFKxUoVlD7MryOZoCzsXCrMGxK0jXx9XXr/crUTojk2PqyI576y9jqqtIO5eSWgmtYjABwboYRVRDF68YY+zR9nSYX4vJoIYxg7GyyuOqA3aIsbprqJGlY7HMAZrqNcEf0tw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 24, 2026 at 4:52=E2=80=AFPM Barry Song <baohua@kernel.org> wrot=
e:
[...]
>
> So I'm fine with the current implementation, but can we change
> the title to something like:
>
> mm/mglru: fix over-reclaim in the debugfs eviction path
>
> Also, over-reclaim mainly occurs with large folios. It would be
> worth highlighting this in the changelog, as you did in v1.

Sorry, looking at scan_folios() again, I'm not sure reducing the
scan batch size actually addresses over-reclaim.

Regardless of whether we pass MAX_LRU_BATCH or MIN_LRU_BATCH,
the number of isolated pages in scan_folios() is already limited
by:

if (!--remaining || max(isolated, skipped_zone) >=3D MIN_LRU_BATCH)
      break;


We can still exceed the isolation budget by isolating a large
folio in either case, but I think that's acceptable. We can't
strictly limit the number of isolated pages based on nr_to_reclaim,
as shrink_folio_list() doesn't guarantee that all isolated folios
will be reclaimed.

What we can do is isolate pages in small batches, such as
MIN_LRU_BATCH, attempt to reclaim them, and check our progress
against nr_to_reclaim after shrink_folio_list(). There is no
guarantee that we will reclaim exactly nr_to_reclaim pages.

Reducing the scan batch size mainly limits the amount of scanning
under the LRU lock, rather than changing the upper bound on the
number of pages isolated by scan_folios().

So perhaps a more accurate title would be:

mm/mglru: reduce the scan batch size in the debugfs eviction path

or

mm/mglru: unify scan batch sizes across eviction paths

I think we should also remove the discussion of over-reclaim from
the changelog. The Fixes tag doesn't seem necessary either.

Thanks,
Barry

