Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C89E8606A31F
	for <linux-mm@archiver.kernel.org>; Fri,  1 Jan 2027 20:53:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=KwXhkd0k
Received: by kanga.kvack.org (Postfix)
	id 72EEA6B00EF; Fri,  1 Jan 2027 15:53:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6E05F6B05B1; Fri,  1 Jan 2027 15:53:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5F6316B05B2; Fri,  1 Jan 2027 15:53:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 2DD1C6B00EF
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 15:53:52 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 0153C160505
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 20:53:49 +0000 (UTC)
X-FDA: 85609108620.22.780B989
Received: from out-2z4y-a128.jellyfish.systems (out-2z4y-a128.jellyfish.systems [198.54.127.128])
	by imf24.hostedemail.com (Postfix) with ESMTP id 36090180010
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 20:53:48 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=tychen.cc header.s=spacemail header.b=KwXhkd0k;
	spf=pass (imf24.hostedemail.com: domain of hi@tychen.cc designates 198.54.127.128 as permitted sender) smtp.mailfrom=hi@tychen.cc;
	dmarc=pass (policy=none) header.from=tychen.cc
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798836828;
	b=anBKvI+Bw7ES+MrRSRzH4Sujnj9AxhNqeH5WIUj7kJdzfOlOEukM8VamtJ7o9xWcG4Aijk
	N5OKXKTcCwjDinv5W3OBXoJNMSeRB2Y4YcN/+/XgemK47LOMR/AwvNYPJdiBZ3QHlQS3nK
	XKWlAXngP2DAZtcZ4JsPcosgvVFQrW4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798836828;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=Nxh0ETs/IlsbWSFQSMhUy1GV4qMEUBpCP7MV/4pcTlM=;
	b=KcgS3kmETPluTX2wHrY/ZBFknymstURI4k7IhM9AVozCrQ4cTLVkn8zz5odxEH5t96+EmJ
	Hf7vUHozJfiW6cnXoaiVkRGMFSAbVLdfP1ek9vpZO99b5YiuNuZcve/rgyeM7K0cYAjfIY
	YNAkwa7GVp9RQu0FdNaT8TwadVGO0F8=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=tychen.cc header.s=spacemail header.b=KwXhkd0k;
	spf=pass (imf24.hostedemail.com: domain of hi@tychen.cc designates 198.54.127.128 as permitted sender) smtp.mailfrom=hi@tychen.cc;
	dmarc=pass (policy=none) header.from=tychen.cc
Received: from tychen.cc (ec2-52-197-241-54.ap-northeast-1.compute.amazonaws.com [52.197.241.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4k1GHY4T1Wz6tkL;
	Fri, 01 Jan 2027 20:53:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tychen.cc;
	s=spacemail; t=1798836811;
	bh=Nxh0ETs/IlsbWSFQSMhUy1GV4qMEUBpCP7MV/4pcTlM=;
	h=From:To:Cc:Subject:Date:From;
	b=KwXhkd0kyvp0ZOsyNYVz4pIHe/Eo2spqcikz9Az4pg+tedRdXqFrklLaZGPRTKOcG
	 +STHE6joalO8c95MC2aFBnTV+X6X5OJAF7O3mZn/i847I4TZd69nxxci8K1ckjuGK2
	 0CgmpHCT6f10h0TVhh/qEwx8XQBD9ymemGoUfq0qu+NBfaCIy6uEJmOdbmh/dK3Ovq
	 bGbHtD96uWj3jOutachAz+iXQiEbVh2ZiCxm3h3QLBkNU1Na5+O52r7HH2RRFjgcbY
	 lYoopm6ThVB5eZr00u4Ppckv62QRfMV+t1NxfKj5zsXxW+S0TZy/Hkcsi98p5Ch3qz
	 SVLm4vIVbJ7TQ==
From: Tianyi Chen <hi@tychen.cc>
To: Tejun Heo <tj@kernel.org>, Jan Kara <jack@suse.cz>,
    Roman Gushchin <roman.gushchin@linux.dev>
Cc: Christian Brauner <brauner@kernel.org>, Liz Fong-Jones <lizf@honeycomb.io>,
 linux-fsdevel@vger.kernel.org, cgroups@vger.kernel.org, linux-mm@kvack.org,
 Tianyi Chen <hi@tychen.cc>
Subject: writeback: retry cleanup when an offline wb drains?
Date: Sat, 02 Jan 2027 05:53:26 +0900
Message-ID: <179883680690.428300.17801155548879805005@tychen.cc>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Envelope-From: hi@tychen.cc
X-Stat-Signature: jmmquejtbpotgg8htthboqwz6wkmyekb
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 36090180010
X-Rspamd-Server: rspam01
X-HE-Tag: 1798836828-447802
X-HE-Meta: U2FsdGVkX1/ts+e+bV9N0c6LzxW9VoOozty/s4c+thlt8WZTRGBmDjjjzEECew1LhFTqNyFWrSw6TdZvuEkolmLr1UmYcseRGS9dR/knVPI9eqMaE0LB7q2GYu8S9uHmYkJjWZ1x/GSww62rBWBYxS+swVSZjoOXervcxFNZkNBOq1VOU2z4iwEB09lI0+MBC4c3rbaJBvJA4wuQDjLX40XBlqFGkwtRszMTfRA4CwK8fPCPXhVXpfSx/Koom1Ag39ClWqPAzYy7r2H17OhsAzlqqEg48FT8lnnyzcHdvqgwdYQPutvl3UIK1ytGpoT2ZmThuYn9ppMsEDKgZf64GNevVhdz0Yk3yR19a3eMd5A0QtAK9+hAcjpUU94UH82GF6MByTUbN6s48WGn++z/BvYpVsmVJZqCmCQz5Ew6wIx+SQ3kFjaTOTohkVslGliZzuoCx0qWXacPeSlwWQSP2AjtGIWhjgJVy7uOIYdMfcUdDJNfXkLqg2D7jn91oOxQk+dMY1emdFqzSkzpc/TxMaKFW3o8Ehl/kU4wmXKhIZ6+w6elGbCOCQfJ5Kz/cqAUH7yhQPS5UCHCs8cpDjXbZWs+wtEY9kyIRdHxCztM3FfW0ceVyiNKk+uWJNqLrMTI224GBP9sXf6qJHuNPHJPrZ41cCk1yT3QwJ5nEAkVeykoPuTXkMe6Fg526/8oT496XqZik3DhLcFM/CNHkUrFdtiX0xGUxsRAInM47CP8t/3B9H+8E5THsJ0nsbjtb2F2rwfIMxivJG36Uz+kA7c2Bz1+fC9kU/9P5wnm4x/oJfKRLn2HpAXm8XXUsqBl0yk0zrsiGUErusyiWO76rBGIy6T6f7oMbHu4w4JSD2OIhLrg0GmZiKPGf9jHWwt3WBscsFoHOVzkXtKyaVELpuTuPm6ePiHifnyFeqnscRJI0IdoPXqwcJO65T2F9AoHw2KtU1GPGtIlNpsWrNIFXFb
 DGXf/kGF
 1k1CSkHURxUEGskOpq6kEWWwDYhDIS2iX4KcpbvlHFcf89/X9zR5Zu8FpR73Jwq3vRpArFlNvNAcIm8RmSOyHyf89NmV+ZkL8qxVyv9Y3gNQ/gXXz9V11d4hMYe21FroLKciWIMr0vtgs9QHd2YzCkDnSDYh9fR0VI/Y6iEcYaOS84Bzqj92YEZlEnaNlRm5KaQIbYHD+M24mj4A7e8XOWo5nbsEI1WEKVTszdFlOs5amFTLyJDAohDxUdiADrzX9iAaZVsr8OMReMr3Mi2k6T63rX1hUEimqM7bJwUNy52u+5bDAqnPeMd6goOyaAy4WspCwpHLF+udAyYbpphRYNn0OMVMqRyz9Am9S1u+2huHzr1P2CO7GuCGTREsg5MgnmWEnSyAXWhC65h1y1JiQ2uEqhstncQBOqyCJe2syOfry/LfFGmO5Ltpkipt7aEcAlCVijFeiCVjC2biQm3Wsie5vT/DDmNAicmbQ509W3YsqBf5t6RBlWpuzx4cNtqZki070RY8rh9xvehtcW0okrXVzLgwbp+0lej/UvSc9A8ePt5rvjgbU3jV4n/AhlC46yDcmBTFK2zZSFRstvwPR+89k79hOpL0zdSucLUzCcFHi1PhALb1yAGzZEt2RwJZrlXxfqxDwacEmGr+RAShKUciTd94b53ElG1K38Za9SHvWIv9iPNl+w3Lb1JN8LQN9qQf+Kf62AgtjdA6Hiv6CU1CsBn0uWzogR7gO4jWFTif0iQSIK4/7d+AcU0C17sBVLwtBIQ1JInIweNrC+XZXQaVPIDJ2+hIGuCOZM18x/XXI9+FhLI7XOTPvfA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

I can cut the fsync() time for a 4 KiB append on XFS from 256.5 ms
to 4.0 ms just by removing an unrelated empty cgroup beforehand.
Those are medians of three KVM boots each on 4282ca8931bb.

The original writer was capped at 16 KiB/s. After it fsynced the
file and exited, I removed its cgroup and ran syncfs(). The append
came from a sibling cgroup with a 1 GiB/s limit.

In a separate trace on ec4bfec84a86 with both writers capped at
16 KiB/s, the new bio queued in the old group for 252 ms even though
syncfs() had emptied the wb's dirty lists. Removing the empty group
triggered another scan [1] and the inode moved to the parent.

Once the wb drains, should cleanup retry on its own or wait for
another cgroup to go offline?

The reproducer is below (idle vs. drop).

Thanks,
Tianyi

[1] https://lore.kernel.org/all/20261015-wb-dying-cgwb-flush-v7-0-9278d9ebaf5d@honeycomb.io/

--- repro.py ---
#!/usr/bin/env python3
"""Run once per fresh VM as root. syncfs covers the whole scratch filesystem.
Use a directly mounted XFS virtio disk and a cgroup v2 parent with io and
memory enabled in cgroup.subtree_control. No other cgroup churn during a run.

    python3 repro.py /mnt/xfs /sys/fs/cgroup idle   # also try drop, pre
"""
import argparse
import ctypes
import os
import tempfile
import time
import traceback
from contextlib import ExitStack
from pathlib import Path

now = time.monotonic
syncfs = ctypes.CDLL(None, use_errno=True).syncfs


def until(deadline):
    time.sleep(max(0, deadline - now()))


def writer(group, path, epoch=None):
    pid = os.fork()
    if pid:
        if os.waitpid(pid, 0)[1]:
            raise SystemExit("writer failed")
        return
    try:
        (group / "cgroup.procs").write_text("0")
        old = epoch is None
        with path.open("xb" if old else "ab", buffering=0) as f:
            if not old:
                until(epoch + 1.5)
            start = now()
            if f.write((b"H" if old else b"C") * 4096) != 4096:
                raise IOError("short write")
            t = now()
            os.fsync(f.fileno())
            end = now()
            ino = os.fstat(f.fileno()).st_ino
        when = "H" if old else f"C write +{1000*(start-epoch):.3f} ms"
        print(f"{when} ino={ino} fsync={1000*(end-t):.3f} ms", flush=True)
    except BaseException:
        traceback.print_exc()
        os._exit(1)
    os._exit(0)


def run(mount, parent, mode):
    if not mount.is_mount() or mount.stat().st_dev == Path("/").stat().st_dev:
        raise SystemExit("use a separate scratch mount")
    dev = mount.stat().st_dev
    disk = f"{os.major(dev)}:{os.minor(dev)}"
    subtree = (parent / "cgroup.subtree_control").read_text().split()
    if not {"memory", "io"} <= set(subtree):
        raise SystemExit("parent needs +memory +io")

    with tempfile.TemporaryDirectory(dir=mount) as tmp, ExitStack() as cleanup:
        path = Path(tmp) / "data"

        def group(base, name, wbps=None):
            p = Path(tempfile.mkdtemp(prefix=name, dir=base))
            cleanup.callback(lambda: p.exists() and p.rmdir())
            if wbps:
                (p / "io.max").write_text(f"{disk} wbps={wbps}")
            return p

        m = group(parent, "M", 1 << 30)
        (m / "cgroup.subtree_control").write_text("+memory +io")
        h = group(m, "H", 16384)
        c = group(m, "C", 1 << 30)
        u = group(parent, "U")

        writer(h, path)
        with path.open("rb") as f:
            if mode == "pre" and syncfs(f.fileno()):
                raise OSError(ctypes.get_errno(), "pre syncfs")
        h.rmdir()
        zero = now()
        until(zero + .2)
        with path.open("rb") as f:
            start = now()
            if syncfs(f.fileno()):
                raise OSError(ctypes.get_errno(), "post syncfs")
            end = now()
        until(zero + 1.1)
        action = now()
        if mode == "drop":
            u.rmdir()
        print(f"{mode} syncfs +{1000*(start-zero):.3f}..{1000*(end-zero):.3f} ms"
              f" action +{1000*(action-zero):.3f} ms", flush=True)
        writer(c, path, zero)
        if path.read_bytes() != b"H"*4096 + b"C"*4096:
            raise IOError("unexpected contents")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("mount", type=Path)
    parser.add_argument("parent", type=Path)
    parser.add_argument("mode", choices=["idle", "drop", "pre"])
    args = parser.parse_args()
    run(args.mount, args.parent, args.mode)

