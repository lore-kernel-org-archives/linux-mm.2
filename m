Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 239AA606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 05:52:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BIZXatee
Received: by kanga.kvack.org (Postfix)
	id 2DD166B05B3; Wed, 23 Dec 2026 00:52:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2B49D6B05B4; Wed, 23 Dec 2026 00:52:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1CBCD6B05B5; Wed, 23 Dec 2026 00:52:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D88CE6B05B4
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 00:52:02 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 2E78A4048D
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 05:52:02 +0000 (UTC)
X-FDA: 85574176884.20.427B773
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	by imf10.hostedemail.com (Postfix) with ESMTP id 49001C0006
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 05:52:00 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=BIZXatee;
	spf=pass (imf10.hostedemail.com: domain of flashhhhha@gmail.com designates 74.125.227.138 as permitted sender) smtp.mailfrom=flashhhhha@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798005120;
	b=O/P3prISAvp3dSqPB/a5Z2riPYb6iSV0xAPaHmsHcT0FbDz/0CEJQbba0eaxxwmDnGGKX4
	R9f+c69CCC25U2we8eQzNzHns87i2RQRAk+Xzhdu32M/IwmBSiLDJOQCYFeoVIv8tV/CkI
	8Kp5pYFOKZBnQBc8MEckSb9tx5HMnN4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798005120;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JUSPLTSxYDTzE7T+WjXHGQ3lk6tZ0LKqOLqfaWMVNyE=;
	b=vrroGD7nqYnwbj5TJBHBu+luygHv4/GNieYzPqXlr+yXuivGPe1AF6EN+JkqABvKddsn1m
	JBFOGNT1zRYH1Z0MfWK0+lD/sBgomyjS4BiIr8KX3IeRZ8Hwk9Bvtw4qzsUV+YykKyFsyl
	6Q3ON2HQHbKPUWV7dcNoxRJLUrwUSOo=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=BIZXatee;
	spf=pass (imf10.hostedemail.com: domain of flashhhhha@gmail.com designates 74.125.227.138 as permitted sender) smtp.mailfrom=flashhhhha@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj2-f10.google.com with SMTP id 98e67ed59e1d1-3b9893509f3so966602a91.0
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 21:51:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798005119; x=1798609919; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JUSPLTSxYDTzE7T+WjXHGQ3lk6tZ0LKqOLqfaWMVNyE=;
        b=BIZXateeouqVN3vDym2rMiVjUfW4B5l+JGdeCoDr+STHL9Vo5YP0lI/x35zJGNtZWV
         D6Rf92r30NLMKT+mcseXvNaEWWygBEPe9EbNDPQaZT/K7pPMzTzLZFlRhF9Wfvb4mJLr
         oNJqAfQ+SAllr2IgKwFVouCczem54j5xU43HdGRNwK2+46K4IX2nDge4abc/P3/9zh9w
         qy6mbKeGJYC5WW3Rpeze+7WxV1KlUKy5AmpgZ+vsht1eXVxxmZTF59JbprpzyMSuAhAk
         wIL3rP6Ivw2k8uAJN7Gou5kg+k3e3Dflagqy8XKOKcMHLVdpg7j5SqEoIwdZd19u4TE3
         nSvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798005119; x=1798609919;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JUSPLTSxYDTzE7T+WjXHGQ3lk6tZ0LKqOLqfaWMVNyE=;
        b=T/JqRPR6QRxwFXj1xUvm6oe51TsB1m+xQJLlMZOWSUuudL5/zun49eLomV7r1sTjAV
         iUe/+9CRVSL//OnxymCMpqCLs4Qapny5T9vBKl68NCh/datmb2cfsVBD841lvPkt6UiH
         S+sA5qWdyCXLjh/+op2RPLR/f0RvpklIzrBQearRx2tzSKVDaPmKZlgHwZuPRMFvMsxo
         FCbZc8OSUVSGqAgmAiD/4gQNSr81hrsuroV2qHjMCWU8amn/xVd6jQof8zmjVgMGXyp7
         UFKPDSBoFuqtvkzySbna0TUJ20yci6QDJifV6/bd3K1t9B3EE6aDM3rlPOq8yojxAhhb
         DuBw==
X-Forwarded-Encrypted: i=1; AL+hErG8HJ/TW1eEnPkEwd8jiTXXE5CJSGuf/YuLNrjjKhGGsRAPzyd18nLQa0IyZkGlWH8bJ9g35IREdw==@kvack.org
X-Gm-Message-State: AB4q+uGrCxmLRkJ7Ef6bviMZvsw+U0p1AmpfxTZ1/53yDqL8nnSZqleK
	4qQO6v8jmEccvrQkda/kpzxBEwPAFcWAw627KvmjC45B7xbEQey/iWU+
X-Gm-Gg: AZFdTZc97P0SfthuJ+3RGMvlPpUEPxKDkCZIQConmM5oivK0L615Kka/fELpGvUDPXk
	cHrmgZKA2f0bEWa40nfFCDT0j8pxP581f5m03ghww46b5Y1tfGPLIcxQY5iQDLXLTRQYFvyfgem
	2X4Xx5eRVaRbIyXzWpVTyh0HWCKt1/sZiT0HCFU+JMvQPDtUkIo2D4QB9hhnoov4keTFHmZ7tZW
	7U6QzO6dDVIYz98N9eDgVmZMujNUL1BQZhykYiYNhPzULk8P1547lyy7qVWWdBsLzltzcTA/tAz
	/khXY3g/GHB4JgBi4sCDOVONlKjyb6l2p+zCc0tLkvco/CWQgOT+BzOsk0PREp0ID8Accgs1o6L
	JwvDTZYrSmbGaUW9Onxy1Ht4OkO08Ccuqordn7FDL+67Fb21n3rSHLSvDLO+DZkRSbpqKS/t9YK
	Ao20iXf50uZmJmeldI2Lzljwanbbo0rDGO4F+AFyL2Ws49/7v1Ui7yEk8pKXQbhBy/1govwlgbr
	amFkS075N1CuoEaVsR5RkAMPgWv8oxr3k62PNExTrciKcG8lHYMfsvmQ2bomMU/bHIyziGpNB54
	4RbFwvIbJK3D33WDxfFdrZQaEDbfai4M0zZ/gFvRLDlVgO+fFrmybVvplBVsRQ==
X-Received: by 2002:a17:90b:3ec7:b0:3bb:98f3:ddda with SMTP id 98e67ed59e1d1-3bbbb7d41b4mr3739444a91.44.1798005118651;
        Tue, 22 Dec 2026 21:51:58 -0800 (PST)
Received: from kernel-lab.tail5e91bb.ts.net ([38.80.189.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd5be0efcsm3713107a91.11.2026.12.22.21.51.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:51:58 -0800 (PST)
From: Yingjie Wang <flashhhhha@gmail.com>
To: Willem de Bruijn <willemb@google.com>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Simon Horman <horms@kernel.org>,
	Florian Westphal <fw@strlen.de>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	netdev@vger.kernel.org,
	netfilter-devel@vger.kernel.org,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next] inet: frags: charge reassembly queues to the netns memory cgroup
Date: Wed, 23 Dec 2026 13:51:37 +0800
Message-ID: <20261223055137.2751746-1-flashhhhha@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <willemb.256c4de5afa9@google.com>
References: <20261213081138.2237272-1-flashhhhha@gmail.com> <179746647810.3147.4254481929577127743@kernel.org> <willemb.256c4de5afa9@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 49001C0006
X-Stat-Signature: q9f9c8nqua444kpa88xdphi3f9r8gq1j
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-HE-Tag: 1798005120-117608
X-HE-Meta: U2FsdGVkX1+9joX4elL7tlG7Upp9eIlR2CqpBY0fFexDcFqiYgrgA0AMZRQTRUw9997MMRyHIFxvQYGbpkFOwwx7rr6/gutETl3DkFQA6dYL/2AhaTnjlzV4M/M6hSB42B1utz418aMYtdaP25TSU/0QyEBDIl7m24R/1MbYStIIc+TeldOD+cFOXWk13EdDmeliZ2Kb4g21hg/M/WwZ6cFnRylLTrgNwDbkv8+/aLehVZHPAm+itVaw9F3NfLocKgYeS75M2norHcQXvfe/5oPE8ERIu87K58Ldlyx+yBujDbOcNZzMGbKXe/BzSviw+au4xMvQjgVLVzOYl/KrOWT/w00s+xq/DWmePs4Gg7OH3Idlx8RQcMWG2vZ9ZEccThsu8ajhek8xAFkBipFc0xkm0DXcJ7xK53ucqdSN1DcNnvwT/Nn5yuZg07gt1siOt7sDFewm1gSyJ6NGK4pBvndjxz961DeNICGKPXTOEjA0L6behp8y8ZTO9lcptU3u+c3zi5GKJKKjF4CuahRap+PlwkL7BjPbUCLDJdDEyXbazuYarH4+z6uCmUvE9Rltf52t+q1Ym+Aeum1c11mbRxnGgWWESouqKfJS6EfCmCkr30qGkz3SYcTwsKN7YckXdhIJTDKg9tXOKqxi1k3eJFgDkeYLt+VAzrKrNgfmLBEfQhKZt4QZSklFnMVnrtroYkj32P/W0SOJ2KcZwOHFmG1XGZ+kVDsf9wrIy1pIfbJx23F7or7JzqUe2W/cAJ2CRGudHmNqrnn+CW4dVnbQ2lvCLmWiwvulJIndHcAgnNZaDTtH5R4BwrmXfaqAL21e9WZ8P6vdCniTcqNqhrsb9srbbA0IEw4ZRQ7V0sT9hmuv0msxPlpPz/2mNMduhpeV6z1FAhYzALDJUX6Jg7dx+hl+nmUpTEzyHX6kthC/J6HrflAZaTGH26n3wu1Gv2C0+30im2OBZtxYZ9kZ87d
 1Wbf1IhG
 wjY8O6QsGNdyY8wvhWpLDDlYEglhYEbgBziWFej3zA+G9+NOJdEZxSHUeqSN58iIujqMAdVXxRwZOBzxeVLunr0mg5kw+0ierJkH3dLel1Eq33BfdW5B5LwNu/21qaoHxGn5pypcpAdmy2uszBtU4qjPSzuvtsMmFlHm3qg/ktwUekjQ18UPlxGs2wm2ILdawyqIPq3gsYU9aCn8u4f97GykN6OtHmTNLP7QEq+YU1WC794lVLhIEsol8YLS7Dretxx5JUB6iScEtpiF834AtZFP/m2XSfNlM7Tt2tZmwQc5DqGu9QzUz5UDM/g3n1N1zVLbFf9SR4XtF3ZH0IkYK62fimRkE5281jZLKwYpLkbL6nROuy2t4Rbe3sJtIeY6Omznk34h+H+0aBEa+3W6n0WmOVRsjRc9azMBcR5QXfGwUk4CJn6Zyfkn7XLvHCX1QdXpSZG4q+bg78Qr1GtQ1tS4gfi0jAIU6VxBVlDG9sfny+IsILorSZTC7Pk3zWjrtNmEUZdGwFTpq4vmSSIpRqfYCr/ESP02fjn4N6ogEgayehb4CF+KrbkENp/jHR6qBjp3fezyLhjkMy14nywv2ZXuCrLNCDt3kwJscXBimg9n8PwadAw/5+S/pE9qe3rgzJK71
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 19, 2026 at 03:48:02PM -0500, Willem de Bruijn wrote:
> Both medium points look valid.
>
> The series also does not apply to net-next currently.
>
> Please address or respond to these medium comments and rebase.

Agreed on both.  They have the same cause: the queues are allocated
because packets arrive, so they are charged in softirq to a cgroup that
did not send them and cannot reclaim them.  A GFP_NOWAIT charge then
drops fragments for a container that sits at memory.max with page
cache, and whoever created the netns pays for its traffic.

The problem I set out to fix is narrower: the owner of a user namespace
can raise ipfrag_high_thresh, ip6frag_high_thresh and
nf_conntrack_frag6_high_thresh without an upper bound.  Instead of
charging the queues, v2 would not let a netns owned by a non-initial
user namespace set these above the current init_net values.  Such a
netns could still lower them, or raise them up to the host's values,
and could still hold that much outside of its memory cgroup, as it can
today with the defaults.  6LoWPAN already does not expose its
thresholds to such a netns.

This partly goes back on 52a773d645e9 ("net: Export ip fragment sysctl
to unprivileged users") and 18dcbe12fe9f ("ipv6: export ip6 fragments
sysctl to unprivileged users"): writes above the cap would fail with
EINVAL.  Would that be acceptable?  If you would rather keep the memcg
charge, I could charge only the queues of a netns whose thresholds are
above the init_net values.  That avoids both points with the default
settings, but needs to track per fragment what was charged.

The patch still applies to net-next as of 73726e7bf8e6; the contest
failure was a conflict with the pending net patches of 13 Dec.  Either
way, v2 will be based on net-next after it reopens.

Thanks,
Yingjie

