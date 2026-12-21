Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9165F606A330
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 21:36:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Izjo4QBC
Received: by kanga.kvack.org (Postfix)
	id 11CBE6B05B6; Mon, 21 Dec 2026 16:36:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 080236B05B7; Mon, 21 Dec 2026 16:36:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ED6576B05B8; Mon, 21 Dec 2026 16:36:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id B08EA6B05B6
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 16:36:03 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id E3C59A1670
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:36:02 +0000 (UTC)
X-FDA: 85569298164.12.36C3C4C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id 3616240008
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:36:01 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Izjo4QBC;
	spf=pass (imf04.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797888961;
	b=L7KRb/ZJTXTVS0vc08jXiKTvZ0pMNZ+TnKinznwhu8+/Kh+frJnBBjuQjAW8LMkZn6Kwro
	hlUwOJYiOXOyA8pUJ9h3acCw9BcW+vglvDfU9PvxxtAZcj2zV9cQl6/PSboFyes1fO/W9p
	DnCnzR2bhmW9JHL+XOUDP6qI9lKg72M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797888961;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=g2Y8DHYh+cX+IReG5aAWCTLtqFh8SZrnH+0tr69oMiI=;
	b=o614TBxDcy7/R8xzDSQ9XGbDKQHfQ4nrfuqA33kCg+Q5JyXmCDrFLsQc2ET7G5cF3Ce9Xt
	Pxo7Qc7S3d1K1nrhST8g7VKqDbjwUtwmtC+5MybuEibZHVNfA14YlCVc4FoGLX2q75xmF5
	gRa+TuSvNUchz1h7MZRrV8KwjoIjwkE=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Izjo4QBC;
	spf=pass (imf04.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D40C461C91;
	Mon, 21 Dec 2026 21:36:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A2601F00AE8;
	Mon, 21 Dec 2026 21:35:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797888960;
	bh=g2Y8DHYh+cX+IReG5aAWCTLtqFh8SZrnH+0tr69oMiI=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Izjo4QBCKEigBljrzAzKPJSbcZla+3bDYyWSK0N3jMtedpVk7p/2H2y9VFOfTIyEc
	 7INqsxjKR4vEb5AYSBnOFmTHI3wGmhe7RfQuF6UmmdkwhCsqzonw5ePW1u3KxYRJ5l
	 OI/W8zfFbGm7o2Gcr833K3f+lGiG79iZL5BJMCB0jRa4pjcIS7B8jVDYTuIZgIDHME
	 GBgzAOu7jkGXARX4EwJfmuT7TuyDAnhhKspL9/wHS0yCikg/NbI2dmQe/LbRW/MP2T
	 Pu1GjkEI7ktve1km3IwuWnBagLxU9nxHbmgd+vQAw4iDF3HRTwlJoBKsWRBMh+cL2h
	 uwXipH6C37Fuw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 8/8] selftests/liveupdate: check handover revival,
 sequence and memory stats
From: Pasha Tatashin <tatashin@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
 Baoquan He <baoquan.he@linux.dev>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, kernel-team@meta.com, 
 Breno Leitao <leitao@debian.org>, sashiko-bot@kernel.org
In-Reply-To: <59433fe8861b6e4d6b07ee557b893258855c3a95.1797802756.git.chris@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
 <59433fe8861b6e4d6b07ee557b893258855c3a95.1797802756.git.chris@chrisdown.name>
Date: Mon, 21 Dec 2026 16:35:44 -0500
Message-Id: <179788894485.2551658.12543627613440632665.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=584; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=RJCx+8h74TL30kFoqXg2ruE12z5/ZgZyyeY8VCKzKRY=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrKZu1PpMIWcIobrBozE3UB4uRdu/KMnrW+Gb8b
 wE1bfYU+sOJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCaymbtQAKCRC7dyhM23N6
 3jv6D/4mjeFEX5TxHCLr86D70x8Krwk8TezgN0Gcg5bhuiQBb83+uUUHzb1E7zgVLJtxymM7dFC
 5I/LG4g1GxoHzdzG/JLCV7ThgzVQBtRpwXT2uop2vVJsa45aex7hBdjRzhte6cv8tFN+vrfpWO+
 Ka89PLLMe2Hc9dkm1d+qMXwj0NjFeU65DpIvzhQzTq9yMXa87F8xTgl5o3X5b5YWRUangICjV0u
 O6NyddZ2lGlMyOXGkCcS8cAPw05aXUqMUeSARiicIeubtf8S8Bt6KM/P8hiPyg+A6WMjvGyk1y+
 MDxNPrs5ok0DvxVmEqTPHSwqBoQXYeCY6KKG/mTmGqsvfJ6tC49of1bkI1EDhauSEATrMFGtVj1
 St1ZoiEHlIgCeSy1eggrqoOri6vN3ih3MMe+MjH79AX2qWbGRHvw5hxp5iqGnMjMTrQpS3GuLBO
 U2gCpyHujicB9542aXuZ+Qvy2yQ+XD7gee3NkvD+nwTpbDRdLcFvGRx3hRozATQNeDCyONOI1Ar
 8lHFPBQ8iMrvQzt9quOAlf0m2Pl+9VfRujPVfFK6caqK+pbxwyJ8SsGuRQH0QAIuLUY0yXL1iZD
 vpbIKN5uuenZ38fbHXCokN6oZtGldwl1vB+/Qum1ioHNn+ROOeQoE+YQBzA8YhUaNnCY2vWC44p
 QrU6jKobpit2TWQ==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 3616240008
X-Stat-Signature: 9ur6izcwfpz8wpiqe5bquct6qsxebh7f
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797888961-509178
X-HE-Meta: U2FsdGVkX18ZZWNL7syHpZ3bV5OqfocxeMJByaB4kNvMBVASCk0rQMYTT/UqTVZKUiwBVDhdbs8yUSNV06GR4hYcg83kptn6beZOH8kk7upsgYaeaMZEyuYdoDlx/g1xMO6Ke4XGOcbAXxHUnHxqJfV5qapdiaAMvSPkqvm39vXYJQKoXzE4c0AJkx0Ov+k38uAqhNiOajILXS9jjXj1PLZR+OdKiDXsCXnopauWi0C1Nmqsav+bOmBkuNDb+PpOTUuq768D+jD5DTsbIM8ftLtyVALUzHkmSi2WzVMcVjW7DUm/H3LECAF6wnmZp3Frljkv6jV6sNoHImAV4o8VG0Och9lpNSt307I33IFGmLH/Goce90OnV4bSUJymHcQJ5eK4kDt3S61QHto6XUHYDirAZ2j5Dp9ZAo/Nnm+EcdiVySucPPbrLLFuDIqecJYjfHaWuEOQn1CL/SwrhV4l3u7tXhIppnbQWnxPrVrY/zCPr7c8f1/TDpTlgFFLimAHlTdq9x88EdXmErZZ+22qHoZQcKk9T7v7ryuWIPY9M5/4sb85y5OURynhbobFqhuDTPvmPvmELwDNoQnZoxOi63MNAS3z7DqDM60ZbQ/3Czbdo9GvfOy/z+ivSPUxuFDnFdM4vqxZhCPkfQdj9WYOo2JSktZM6V3KKgbX+IXpLHTpk8+aIngaISGWI3LNMSUFZZm+U5zPQrJJQN1X1eaI+k8k+J8AKQBVTa3AlD+OmD3MWQMefOn7szku32m/4XdsKtgSdvme518FAUVVg355MZKQnGJV/qVONb2ehru8AZNXsyL6S0rG9Be8y5JmdHKOQj1YunkVBEc/Yes0ZdwkGQTLG6qF5ujEADEem1pqgOChjS8AaPg00rB+3Upqj7vttOs0fJOGBAuN9eKfPSkBLS/MCfjM+55gAxZFT8u0TLGmgx7raC2JAmWAMK9A8W5JDGQut9hifT8xAewKzpT
 0wBMMHwf
 9M6gfUJe2edDN/59Ap+OIqaJYI+yfjKyYZhQAZ6X4/LIacU+tmyKk+c0crkSl7LphHKH0fjEUzYO2AJ5IDfVKIqucNdReChRYR7O0G0RN9w1yLxTQgRmD6E8mzQztLozlC4LAbTj4IwMSsdwzxfAgdNW8hdJ4IjrbZhg/MqVXp99467GvrExIQZFV852OMz92k5tuSLIK2PupoQFxudn21QdD01SV6fV4aBltoPI1Gz0VXaKB9X0/XU1NY96HxvcQDrzGzDyN+sCSefJGQ+5OZwsTrX/gr+IWAEgJX6OUxm7tmYIuHXo7sXAk5Hyqq4/wZ8M/vNf7JcEpgascAwdYQv39t3JNgdItBXu3Hio8yceBKwsF8VwVYnyYiP1uqcqLOtt9SQ8eBD63J0G5hRLB6GneNovjRHrmHuU0neRbzgUve9G3c8Lw6wQV16ohlfApoJ7WMRrjoUGAzzMgkGbHnqTGlQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 20 Dec 2026 13:41:38 -0800, Chris Down <chris@chrisdown.name> wrote:
> Extend the handover stats test to cover the new files. On the first
> boot, kho/incoming/state should be none, liveupdate_num 0, and both KHO
> sizes 0. After the kexec, the handover should be revived and
> liveupdate_num should be 1.
> 
> restored_size should grow by at least a page each time a memfd is
> retrieved or dropped. The memfd in the unclaimed session is retrieved
> last, once everything else is done.
> 
> [...]

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha


